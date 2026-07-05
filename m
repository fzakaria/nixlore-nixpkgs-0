From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Sun, 05 Jul 2026 22:59:46 +0000
Message-ID: <501943.rc3525778003@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3525197946@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3525197946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3525778003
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

In practice I think hardcoding this is a mistake. We should just accept a `database.uri` that allows full customization, has a reasonable default per `database.type` and examples..
