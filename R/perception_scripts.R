

getData <- function() {
  
  df <- NA
  
  files <- c('data/mtest_HVpercept_RH_2.csv',
             'data/mtest_HVpercept_LH_2.csv')
  
  # files <- c('/media/marius/B0C4-88D5/HVsaccades/data/data/perception/alice_HVpercept_LH_1.csv',
  #            '/media/marius/B0C4-88D5/HVsaccades/data/data/perception/alice_HVpercept_RH_1.csv')
  
  for (file in files) {
    
    dat <- read.csv(file, stringsAsFactors = FALSE)
    
    dat$response[which(dat$response == 'abort')] <- NA
    dat$response <- as.numeric(dat$response)
    
    if (is.data.frame(data)) {
      df <- rbind(df, dat)
    } else {
      df <- dat
    }
    
  }
  
  
  
  return(df)
  
}


getConditions <- function() {
  
  return(data.frame(aw_tilt = c(90, 0,  0),
                    bs_tilt = c( 0, 0, 90)))
  
}

plotAllTestData <- function() {
  
  df = getData()
  conditions = getConditions()
  
  layout(mat=matrix(c(1:3), nrow=1, byrow=TRUE))
  
  for (cond_no in c(1:dim(conditions)[1])) {
    
    aw_tilt <- conditions$aw_tilt[cond_no]
    bs_tilt <- conditions$bs_tilt[cond_no]
    
    subdf <- df[which(   df$aw_tilt == aw_tilt 
                       & df$bs_tilt == bs_tilt ), ]
    
    plotCondTestData(subdf)
    
    title(main=sprintf('AW tilt: %0.1f - BS tilt: %0.1f', aw_tilt, bs_tilt))
    
  }
  
}


plotCondTestData <- function(df) {
  
  # print(str(df))
  
  plot(NULL,
       xlim=c(-6,6), ylim=c(0,1),
       main='', xlab='distance difference', ylab='proportion AW chosen',
       bty='n', ax=F)
  
  avg_resp <- aggregate(response ~ dist_diff, data=df, FUN=mean)
  
  lines( x = c(-6,6), y=c(.5,.5), col='grey', lty=2, lw=2)
  lines( x = avg_resp$dist_diff,
         y = avg_resp$response,
         col='blue')
  
  axis(side = 1, at=c(-6,-3, 0, 3, 6))
  axis(side = 2, at=c(0,0.5,1))
  
}