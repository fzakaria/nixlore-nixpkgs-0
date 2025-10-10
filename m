From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dolibarr: support PostgreSQL + H2O
Date: Fri, 10 Oct 2025 11:07:51 +0000
Message-ID: <449173.rc2419474691@nixpkgs.nixlore.dev>
In-Reply-To: <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev> <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173#discussion_r2419474691
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -55,16 +55,38 @@ let
> [...]
> +    if cfg.database.createLocally then
> +      {
> +        "mysql" = config.services.mysql.settings.mysqld.port;
> +        "postgresql" = config.services.postgresql.settings.port;
> +      }
> +      .${cfg.database.type}
> +    else
> +      cfg.port;

Maybe I misunderstand what is going on here, but shouldn't this be `cfg.database.port`?
