From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Tue, 28 Apr 2026 18:15:40 +0000
Message-ID: <501943.rc3156298901@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3053695282@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3053695282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3156298901
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -13,7 +13,21 @@ let
> [...]
> +      "postgres://${cfg.database.user}@${cfg.database.host}/${cfg.database.name}${lib.optionalString dbIsLocal "?host=/run/postgresql"}";
> +
> +  # postgresql.target waits for postgresql-setup.service (which runs
> +  # ensureDatabases / ensureUsers) to complete, avoiding race conditions
> +  # where the syncserver starts before its database and role exist.
> +  dbService = if dbIsMySQL then "mysql.service" else "postgresql.target";
> +
> +  syncserver = cfg.package.override { dbBackend = cfg.database.type; };

Resolved
