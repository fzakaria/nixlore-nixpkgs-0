From: "TheGlitch76" <TheGlitch76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 30 Oct 2026 16:09:42 +0000
Message-ID: <524420.rc4425765079@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4425765079
X-GitHub-Login: TheGlitch76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,349 @@
> [...]
> +
> +    DB_DATABASE = "pelican";
> +    DB_USERNAME = "pelican";
> +    DB_CONNECTION = "mariadb";
> +    DB_HOST = "localhost";
> +    DB_SOCKET = "/run/mysqld/mysqld.sock";
> +
> +    REDIS_HOST = "localhost";

May as well use a unix socket with `REDIS_SCHEME = "unix"` and `REDIS_PATH = config.services.redis.servers.pelican.unixSocket;`
