From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Fri, 09 Oct 2026 13:20:37 +0000
Message-ID: <471466.c6081722659@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-6081722659
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there's more we should turn off or at least hide behind a "be-pedantic" flag:

```
>> Problem: [try_files_is_evil_too] try_files used without open_file_cache.
Description: Using try_files without open_file_cache adds extra stat() calls per request and can cause significant performance overhead.
Additional info: https://gixy.io/plugins/try_files_is_evil_too/
Reason: `try_files` introduces extra filesystem lookups without `open_file_cache`.
Pseudo config:

server {
        server_name nextcloud;
        
        location ^~ /.well-known {
                try_files $uri $uri/ =404;
        }

        location ~ \.php(?:$|/) {
                try_files $fastcgi_script_name =404;
        }

        location ~ \.(?:css|js|mjs|svg|gif|ico|jpg|jpeg|png|webp|wasm|tflite|map|html|ttf|bcmap|mp4|webm|ogg|flac)$ {
                try_files $uri /index.php$request_uri;
        }

        location ~ ^\/(?:updater|ocs-provider)(?:$|\/) {
                try_files $uri/ =404;
        }

        location / {
                try_files $uri $uri/ /index.php$request_uri;
        }
}

```
