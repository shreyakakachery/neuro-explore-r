# Install packages (run in console)
# install.packages("package1", "package2")

# Load packages
library(ggplot2)
library(tidyverse)
library(fishualize)
library(NeuroDataSets)

# Browse available datasets
view_datasets_NeuroDataSets()

# Pick a dataset
data(bilingual_brains_df)
df <- bilingual_brains_df

# Dataset documentation (run in console)
# ?bilingual_brains_df

# View the dataset
names(df)
glimpse(df) 
head(df)     
summary(df)   
ncol(df)

# Check data quality
colSums(!is.na(df)) 
colSums(is.na(df)) 
sum(duplicated(df)) 

# Distributions
proficiency_hist <- ggplot(df, aes(proficiency)) +
  geom_histogram(bins = 20, 
                 fill = fish(1, option = "Acanthurus_olivaceus", begin = 0.6)) +
  labs(
    title = "Distribution of Proficiency Score",
    subtitle = "Left inferior parietal region",
    x = "Proficiency Score",
    y = "Count"
  ) +
  theme_minimal()
proficiency_hist

greymatter_hist <- ggplot(df, aes(greymatter)) +
  geom_histogram(bins = 20, 
                 fill = fish(1, option = "Acanthurus_olivaceus", begin = 0.25)) +
  labs(
    title = "Distribution of Grey Matter Density",
    subtitle = "Left inferior parietal region",
    x = "Grey Matter Density",
    y = "Count"
  ) +
  theme_minimal()
greymatter_hist

# Correlation
correlation_scat <- ggplot(df, aes(proficiency, 
               greymatter, 
               colour = proficiency)) +
  geom_point(size = 3) +
  scale_colour_fish(option = "Acanthurus_olivaceus") +
  labs(
    title = "Second Language Proficiency and Grey Matter",
    subtitle = "Left inferior parietal region",
    x = "Proficiency Score",
    y = "Grey Matter Density",
    colour = "Proficiency"
  ) +
  theme_minimal()
correlation_scat

correlation <- cor(df$proficiency, df$greymatter)
correlation
