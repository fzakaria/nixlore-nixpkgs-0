From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Tue, 22 Jul 2025 10:22:18 +0000
Message-ID: <425872.rc2222059135@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2217807305@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2217807305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2222059135
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,310 @@
> [...]
> +    services.booklore.environment = {
> +      BOOKLORE_DATA_DIR = cfg.dataDir;
> +      BOOKLORE_BOOK_DIR = cfg.bookDir;
> +      DATABASE_HOST = if cfg.database.host != null then cfg.database.host else "127.0.0.1";
> +      DATABASE_PORT = if cfg.database.port != null then toString cfg.database.port else "3306";
> +      DATABASE_USERNAME = cfg.database.user;
> +      SERVER_PORT = toString cfg.api.port;
> +    };

line 182 sets the systemd environment to `cfg.environment`.

This here initializes `cfg.environment` with needed ones. It should not be updated, because doing it this way allows the user to overwrite them with `lib.mkForce`.
