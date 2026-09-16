From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 16 Sep 2026 20:42:12 +0000
Message-ID: <544604.rc4030580717@nixpkgs.nixlore.dev>
In-Reply-To: <544604.rc4018565997@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.rc4018565997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4030580717
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hindsight-api.nix b/nixos/modules/services/misc/hindsight-api.nix
> @@ -0,0 +1,226 @@
> [...]
> +  # breaking alembic. NixOS patches DEFAULT_PGSOCKET_DIR to /run/postgresql.
> +  dbUri =
> +    if cfg.database.uri != null then
> +      cfg.database.uri
> +    else if cfg.database.createLocally then
> +      "postgresql://hindsight-api@/${cfg.database.name}"
> +    else
> +      null;

Adopted as suggested. Note: `database.name` default changed from `hindsight` to `hindsight-api` so the `ensureDBOwnership = true` same-name assertion in `postgresql.nix` is satisfied, and the `CREATE EXTENSION vector` moved out of `postgresql-setup`'s `ExecStartPost` into a dedicated superuser oneshot (`hindsight-api-db-init`) since pgvector ships no `trusted = true` and the service runs as DynamicUser.
