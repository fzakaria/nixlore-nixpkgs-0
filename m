From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 16 Aug 2026 04:26:11 +0000
Message-ID: <524420.rc3790933898@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3790933898
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,333 @@
> [...]
> +    DB_DATABASE = "panel";
> +    DB_USERNAME = "pelican";
> +    DB_CONNECTION = "mariadb";
> +    DB_HOST = "localhost";
> +    DB_SOCKET = "/run/mysqld/mysqld.sock";
> +
> +    REDIS_HOST = "localhost";
> +    CACHE_DRIVER = "redis";

```suggestion
    CACHE_STORE = "redis";
```

I think the variable to use redis for the cache is actually this one, see [the config options here](https://github.com/pelican-dev/panel/blob/main/config/cache.php), and [the artisan redis setup command here](https://github.com/pelican-dev/panel/blob/622d673c676e58d09ed54fc17eaab8221f85803c/app/Console/Commands/Environment/RedisSetupCommand.php#L36-L38). This value also got set in my `.env` when I used the installer and told it to use redis for the cache.
