From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Fri, 01 Aug 2025 22:55:14 +0000
Message-ID: <428568.rc2248977177@nixpkgs.nixlore.dev>
In-Reply-To: <428568.rc2246619725@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.rc2246619725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2248977177
X-GitHub-Login: tbaldwin-dev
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

I thought VectorChord was the successor to pgvecto.rs and has been adopted by Immich. Are we waiting for Immich to drop support for pgvecto.rs first? If you have VectorChord enabled and pgvecto.rs disabled, then the module should in theory support PG17 correct?
