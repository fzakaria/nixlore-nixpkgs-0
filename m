From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 10:58:56 +0000
Message-ID: <589604.c7007145761@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7007145761
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean `/var/lib/pelican/.composer` and `/var/cache/pelican/composer` being renamed to something like `/var/lib/pelican/composer/home` and `/var/cache/pelican/composer/cache` (sorry, I meant `cache` instead of `project`) for clarity

Gotcha, but by default composer's home is at `~/.composer` (which there already exists a `/var/lib/pelican/.composer` directory for me) or `$XDG_CONFIG_HOME/composer` and the cache directory is either at `$XDG_CACHE_HOME/composer` or `$COMPOSER_HOME/cache`, so I think the current values make sense to me at least. Maybe `$COMPOSER_HOME` should be changed to `/var/lib/pelican/.config/composer`.

https://getcomposer.org/doc/03-cli.md#composer_home
https://getcomposer.org/doc/03-cli.md#composer_cache_dir
