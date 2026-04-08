From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:27:45 +0000
Message-ID: <501943.rc3053695282@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3053695282
X-GitHub-Login: ntninja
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

Suggestion alongside exposing alias in `pkgs/top-level/all-packages.nix` and making the `package` attribute nullable (see below):

```suggestion
  syncserver =
    if cfg.package != null then
      cfg.package
    elif cfg.database.type == "mysql" then
      pkgs.syncstorage-rs-mysql
    else
      pkgs.syncstorage-rs-pgsql;
```

That way, you don’t require the supplied (potentially custom) package to implement the `dbBackend` attribute.
