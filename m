From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:20:50 +0000
Message-ID: <434501.rc2280939742@nixpkgs.nixlore.dev>
In-Reply-To: <434501.patch.04948a4253fe@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.patch.04948a4253fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280939742
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -3,13 +3,9 @@
> [...]
> -  # Enable recursion into attribute sets that nix-env normally doesn't look into
> -  # so that we can get a more complete picture of the available packages for the
> -  # purposes of the index.
> +  # Remove Packages sets that we don't want to have appear on search.nixos.org and the index.
>    packageOverrides =
> -    super:
> -    with super;
> -    lib.mapAttrs (_: set: recurseIntoAttrs set) {

I don't think we can ultimately do that last change. For example, I'd like to add `postgresqlPackages` here, too, eventually (just didn't get to it, yet). You can currently search only for `postgresql17Packages` (and all other version numbers, specifically), but I argue it should be the other way around: No need to expose all the packages 5 times for different PG versions, it would be better if we only exposed `postgresqlPackages` in the search.
