From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Sun, 05 Jul 2026 23:26:51 +0000
Message-ID: <501943.rc3525818085@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3525197946@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3525197946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3525818085
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -13,7 +13,21 @@ let
> [...]
> +  dbIsMySQL = cfg.database.type == "mysql";
> +  dbIsPostgreSQL = cfg.database.type == "postgresql";
> +
> +  dbURL =
> +    if dbIsMySQL then
> +      "mysql://${cfg.database.user}@${cfg.database.host}/${cfg.database.name}${lib.optionalString dbIsLocal "?socket=/run/mysqld/mysqld.sock"}"
> +    else
> +      "postgres://${cfg.database.user}@${cfg.database.host}/${cfg.database.name}${lib.optionalString dbIsLocal "?host=/run/postgresql"}";

I guess this is fine after all. I missed the GET parameters. We should have guidance on when we select the UNIX domain socket.
