From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Fri, 01 Aug 2025 07:55:25 +0000
Message-ID: <428568.rc2247251440@nixpkgs.nixlore.dev>
In-Reply-To: <428568.rc2246619725@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.rc2246619725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2247251440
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

The problem is that pgvecto.rs does not support PG17. Perhaps the message can be adjusted
