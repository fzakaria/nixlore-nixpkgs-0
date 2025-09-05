From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Fri, 05 Sep 2025 08:19:55 +0000
Message-ID: <439142.rc2324433872@nixpkgs.nixlore.dev>
In-Reply-To: <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2324433872
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -101,6 +101,10 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace src/Storages/System/StorageSystemLicenses.sh \
>         --replace-fail '$(git rev-parse --show-toplevel)' "$NIX_BUILD_TOP/$sourceRoot"
>    ''
> +  # Can be removed after https://github.com/ClickHouse/ClickHouse/pull/86505

Please use `fetchurl` and `patches` to pull [this commit](https://github.com/ClickHouse/ClickHouse/pull/86505/commits/67a42b78cdf1c793e78c1adbcc34162f67044032); many examples in nixpkgs of doing this.

In general, we prefer patches over `sed` commands, and prefer pulling patches from upstream instead of vendoring them in nixpkgs.

This isn't a blocking comment, but I would like to see it.

Or if there is a new release that includes it, this commit can be dropped.
