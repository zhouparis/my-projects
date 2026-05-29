FROM nginx:alpine

# In-container nginx config (gzip, caching, hub fallback)
COPY default.conf /etc/nginx/conf.d/default.conf

# Only the site content goes into the web root — build files stay out
COPY site/ /usr/share/nginx/html/
