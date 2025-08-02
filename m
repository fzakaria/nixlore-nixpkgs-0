From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Sat, 02 Aug 2025 03:36:40 +0000
Message-ID: <428568.rc2249104485@nixpkgs.nixlore.dev>
In-Reply-To: <428568.rc2246619725@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.rc2246619725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2249104485
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -233,7 +244,9 @@ in
>        }
>        {
>          # When removing this assertion, please adjust the nixosTests accordingly.
> -        assertion = cfg.database.enable -> lib.versionOlder config.services.postgresql.package.version "17";
> +        assertion =
> +          (cfg.database.enable && cfg.database.enableVectors)
> +          -> lib.versionOlder config.services.postgresql.package.version "17";
>          message = "Immich doesn't support PostgreSQL 17+, yet.";

Correct, if only vectorchord is in use, PG17 is supported.
We need pgvecto.rs for the automatic migration, as both pgvecto.rs and vectorchord must be installed: https://immich.app/docs/administration/postgres-standalone/#migrating-to-vectorchord

It's also possible to perform the migration manually, but I think it's more work.
