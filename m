From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: set systemd Type to notify-reload when possible
Date: Fri, 05 Sep 2025 08:33:57 +0000
Message-ID: <434262.r3188484539@nixpkgs.nixlore.dev>
In-Reply-To: <434262@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262#pullrequestreview-3188484539
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I deploy this to a relatively normal Nextcloud installation, the reload runs into a timeout:

```

Sep 05 08:29:10 cloud php-fpm[1779427]: [NOTICE] Reloading in progress ...
Sep 05 08:29:10 cloud systemd[1]: Reloading PHP FastCGI Process Manager service for pool nextcloud...
Sep 05 08:29:10 cloud php-fpm[1779427]: [NOTICE] reloading: execvp("/nix/store/7c9pia7r4vvjb28lmndm46pkzqdc65wv-php-with-extensions-8.3.24/bin/php-fpm", {"/nix/store/7c9pia7r4vvjb28lmndm46pkzqdc65wv-php-with-extensions-8.3.24/bin/php-fpm", "-y", "/nix/store/c6lm1hzg6v4ygiinvw6s3inprp6ksxx1-phpfpm-nextcloud.conf", "-c", "/nix/store/xpq174hpbllkiw7hgryi43k91433ssxg-php.ini"})
Sep 05 08:29:10 cloud php-fpm[1779427]: [NOTICE] using inherited socket fd=7, "/run/phpfpm/nextcloud.sock"
Sep 05 08:29:10 cloud php-fpm[1779427]: [NOTICE] using inherited socket fd=7, "/run/phpfpm/nextcloud.sock"
Sep 05 08:29:10 cloud php-fpm[1779427]: [NOTICE] fpm is running, pid 1779427
Sep 05 08:29:11 cloud php-fpm[1779427]: [NOTICE] ready to handle connections
Sep 05 08:29:11 cloud php-fpm[1779427]: [NOTICE] systemd monitor interval set to 10000ms
[...]
Sep 05 08:29:56 cloud systemd[1]: phpfpm-nextcloud.service: Reload operation timed out. Killing reload process.
Sep 05 08:29:56 cloud systemd[1]: Reload failed for PHP FastCGI Process Manager service for pool nextcloud.
```

The reload signal was correctly handled given the logs, but apparently the sd_notify isn't happening?

Did you have some special configuration that made it work for you and we're probably missing in nixpkgs?

This is btw not a Nextcloud-specific thing, I can reproduce this with other phpfpm installations as well.

Blocking for now to prevent accidental merges until this is resolved.
