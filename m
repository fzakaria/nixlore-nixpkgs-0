From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add rfc42 settings option
Date: Thu, 16 Oct 2025 20:03:47 +0000
Message-ID: <444920.c3412650791@nixpkgs.nixlore.dev>
In-Reply-To: <444920@nixpkgs.nixlore.dev>
References: <444920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444920#issuecomment-3412650791
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you even express the nginx config format in rfc42 style options?

I'm not an expert on advanced nginx features, but most of the stuff I have in my config seems to work (I've tried converting my own config to use this code & everything seemed to work, not running it in production yet though - maybe if I find some free time during the weekend I'll give it a shot)

> The format is highly ordering dependent and allows repeating of some options, but not all. The semantics of some options is totally different to others.

ordering of options is something I haven't solved yet... I think there might be some hack (ab)using alphabetical ordering but that shouldn't be the 'official supported way' to use this option

repeating of options can be solved by using lists, since the nginx config format doesn't use them
```
include = [
  "foo"
  "bar"
];

# evaluates to:

include foo;
include bar;
```
> We need merging at multiple levels like servers, virtualhosts, locations and probably some more but also allow overrides there.

wdym allowing overrides? the 'regular' nginx options? my idea is that you either use `nginx.settings` \*or\* the other `nginx.*` options, combining these would be a nightmare

some example code
multiline strings are still a bit messy, but I feel like there's something here

this is the example config copied from the documentation iirc
```nix
nixosConfigurations.h = nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = [
    {
      services.nginx.settings = {

        user = "www-data";
        worker_processes = "auto";
        worker_rlimit_nofile = 8192;
        events = {
          worker_connections = 8000;
        };
        error_log = "/var/log/nginx/error.log warn";
        pid = "/var/run/nginx.pid";
        include = "custom.d/*.conf";
        http = {
          include = [
            "h5bp/media_types/media_types.conf"
            "h5bp/web_performance/compression.conf"
            "h5bp/security/server_software_information.conf"
            "h5bp/media_types/character_encodings.conf"
            "h5bp/web_performance/cache_expiration.conf"
          ];
          log_format = ''
            main  '$remote_addr - $remote_user [$time_local] "$request" '
                  '$status $body_bytes_sent "$http_referer" '
                  '"$http_user_agent" "$http_x_forwarded_for"'
          '';
          access_log = "/var/log/nginx/access.log main";
          keepalive_timeout = "20s";
          sendfile = true;
          tcp_nopush = true;
          "map $sent_http_content_type $cache_control" = {
            default = "public, immutable, stale-while-revalidate";
            "" = "no-store";
            "~*application/manifest\+json" = "public";
            "~*text/cache-manifest" = "";
            "~*image/svg\+xml" = "public, immutable, stale-while-revalidate";
            "~*application/(atom|rdf|rss)\+xml" = "public, stale-while-revalidate";
            "~*text/html" = "private, must-revalidate";
            "~*text/markdown" = "private, must-revalidate";
            "~*text/calendar" = "private, must-revalidate";
            "~*json" = "";
            "~*xml" = "";
          };
          "map $sent_http_content_type $x_frame_options" = {
            "~*text/html" = "DENY";
          };
          "map $sent_http_content_type $content_security_policy" = {
            "~*text/(html|javascript)|application/pdf|xml" =
              ''"default-src 'self'; base-uri 'none'; form-action 'self'; frame-ancestors 'none'; object-src 'none'; upgrade-insecure-requests"'';
          };
          "map $sent_http_content_type $permissions_policy" = {
            "~*text/(html|javascript)|application/pdf|xml" =
              ''"accelerometer=(),autoplay=(),browsing-topics=(),camera=(),display-capture=(),document-domain=(),encrypted-media=(),fullscreen=(),geolocation=(),gyroscope=(),magnetometer=(),microphone=(),midi=(),payment=(),picture-in-picture=(),publickey-credentials-get=(),screen-wake-lock=(),sync-xhr=(self),usb=(),web-share=(),xr-spatial-tracking=()"'';
          };
          "map $sent_http_content_type $referrer_policy" = {
            "~*text/(css|html|javascript)|application\/pdf|xml" = "strict-origin-when-cross-origin";
          };
          "map $sent_http_content_type $coep_policy" = {
            "~*text/(html|javascript)|application/pdf|xml" = "require-corp";
          };
          "map $sent_http_content_type $coop_policy" = {
            "~*text/(html|javascript)|application/pdf|xml" = "same-origin";
          };
          "map $sent_http_content_type $corp_policy" = {
            "~*text/(html|javascript)|application/pdf|xml" = "same-origin";
          };
          "map $sent_http_content_type $cors" = {
            "~*image/" = "*";
            "~*font/" = "*";
            "~*application/vnd.ms-fontobject" = "*";
            "~*application/x-font-ttf" = "*";
            "~*application/font-woff" = "*";
            "~*application/x-font-woff" = "*";
            "~*application/font-woff2" = "*";
          };
        };

      };

    }
  ];
};
```
one `:bl nixosConfigurations.h.config.services.nginx.generatedConfigFile` later:
```
error_log /var/log/nginx/error.log warn;
events {
        worker_connections 8000;
}
http {
        access_log /var/log/nginx/access.log main;
        include h5bp/media_types/media_types.conf;
        include h5bp/web_performance/compression.conf;
        include h5bp/security/server_software_information.conf;
        include h5bp/media_types/character_encodings.conf;
        include h5bp/web_performance/cache_expiration.conf;
        keepalive_timeout 20s;
        log_format main  '$remote_addr - $remote_user [$time_local] "$request" '
      '$status $body_bytes_sent "$http_referer" '
      '"$http_user_agent" "$http_x_forwarded_for"'
;
        map $sent_http_content_type $cache_control {
                 no-store;
                default public, immutable, stale-while-revalidate;
                ~*application/(atom|rdf|rss)+xml public, stale-while-revalidate;
                ~*application/manifest+json public;
                ~*image/svg+xml public, immutable, stale-while-revalidate;
                ~*json ;
                ~*text/cache-manifest ;
                ~*text/calendar private, must-revalidate;
                ~*text/html private, must-revalidate;
                ~*text/markdown private, must-revalidate;
                ~*xml ;
        }
        map $sent_http_content_type $coep_policy {
                ~*text/(html|javascript)|application/pdf|xml require-corp;
        }
        map $sent_http_content_type $content_security_policy {
                ~*text/(html|javascript)|application/pdf|xml "default-src 'self'; base-uri 'none'; form-action 'self'; frame-ancestors 'none'; object-src 'none'; upgrade-insecure-requests";
        }
        map $sent_http_content_type $coop_policy {
                ~*text/(html|javascript)|application/pdf|xml same-origin;
        }
        map $sent_http_content_type $corp_policy {
                ~*text/(html|javascript)|application/pdf|xml same-origin;
        }
        map $sent_http_content_type $cors {
                ~*application/font-woff *;
                ~*application/font-woff2 *;
                ~*application/vnd.ms-fontobject *;
                ~*application/x-font-ttf *;
                ~*application/x-font-woff *;
                ~*font/ *;
                ~*image/ *;
        }
        map $sent_http_content_type $permissions_policy {
                ~*text/(html|javascript)|application/pdf|xml "accelerometer=(),autoplay=(),browsing-topics=(),camera=(),display-capture=(),document-domain=(),encrypted-media=(),fullscreen=(),geolocation=(),gyroscope=(),magnetometer=(),microphone=(),midi=(),payment=(),picture-in-picture=(),publickey-credentials-get=(),screen-wake-lock=(),sync-xhr=(self),usb=(),web-share=(),xr-spatial-tracking=()";
        }
        map $sent_http_content_type $referrer_policy {
                ~*text/(css|html|javascript)|application/pdf|xml strict-origin-when-cross-origin;
        }
        map $sent_http_content_type $x_frame_options {
                ~*text/html DENY;
        }
        sendfile on;
        tcp_nopush on;
}
include custom.d/*.conf;
pid /var/run/nginx.pid;
user www-data;
worker_processes auto;
worker_rlimit_nofile 8192;
```
