From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 19 May 2026 22:08:15 +0000
Message-ID: <471466.c4492458761@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-4492458761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the config, I think.

> \n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n

```
pid /run/nginx/nginx.pid;
error_log stderr;
daemon off;
events {
}
http {
        # Load mime types and configure maximum size of the types hash tables.
        include /nix/store/b73wvf83q4cjwzz99pdanbl8qpfawr69-mailcap-2.1.54/etc/nginx/mime.types;
        types_hash_max_size 2688;
        include /nix/store/ciz3axvjr9w5q2wjqbj9b8ziqc8v4q4n-nginx-1.31.0/conf/fastcgi.conf;
        include /nix/store/ciz3axvjr9w5q2wjqbj9b8ziqc8v4q4n-nginx-1.31.0/conf/uwsgi_params;
        default_type application/octet-stream;
        ssl_protocols TLSv1.2 TLSv1.3;
        ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POL>
        # $connection_upgrade is used for websocket proxying
        map $http_upgrade $connection_upgrade {
                default upgrade;
                ''      close;
        }
        client_max_body_size 10m;
        server_tokens off;
        log_format ceeformat '@cee: {"status":"$status",'
                '"request_time":$request_time,'
                '"upstream_response_time":$upstream_response_time,'
                '"pipe":"$pipe","bytes_sent":$bytes_sent,'
                '"connection":"$connection",'
                '"remote_addr":"$remote_addr",'
                '"host":"$host",'
                '"timestamp":"$time_iso8601",'
                '"request":"$request",'
                '"http_referer":"$http_referer",'
        '"upstream_addr":"$upstream_addr"}';
        server {
                listen 0.0.0.0:80 ;
                listen [::0]:80 ;
                server_name !@$$(#*% ;
                location ~@#*$*!) {
                        proxy_pass ;;;;
                }
        }
        server {
                listen 0.0.0.0:80 ;
                listen [::0]:80 ;
                server_name 0.my.test ;
                access_log syslog:server=unix:/dev/log,facility=user,tag=mytag,severity=info ceeformat;
        location /favicon.ico { allow all; access_log off; log_not_found off; }
        }
        server {
                listen 0.0.0.0:80 ;
                listen [::0]:80 ;
                server_name localhost ;
                root /nix/store/4w5dwp1ccp2wv7ljglh02lqffk0p7kqq-testdir;
        }
}
