From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql18Packages: fix build or mark as broken
Date: Fri, 08 Aug 2025 08:04:05 +0000
Message-ID: <429371.rc2262232930@nixpkgs.nixlore.dev>
In-Reply-To: <429371.rc2262201124@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev> <429371.rc2262201124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371#discussion_r2262232930
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -66,7 +66,12 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
>      # https://www.citusdata.com/updates/v12-0/#deprecated_features
> -    broken = lib.versionOlder postgresql.version "15";
> +    broken =
> +      lib.versionOlder postgresql.version "15"
> +      ||
> +        # PostgreSQL 18 support issue upstream: https://github.com/citusdata/citus/issues/7978
> +        # Check after next package update.
> +        (lib.versionAtLeast postgresql.version "18" && finalAttrs.version == "13.0.3");

Sounds much better, will change it later today
