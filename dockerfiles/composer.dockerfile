FROM composer:latest
RUN addgroup -g 1000 Laravel && adduser -G Laravel -g laravel -s /bin/sh -D Laravel
USER Laravel
WORKDIR /var/www/html
ENTRYPOINT ["composer"]
CMD ["install", "--ignore-platform-reqs"]