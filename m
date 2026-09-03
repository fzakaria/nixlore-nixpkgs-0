From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc914.enummapset: fix tests with containers 0.8, adopt
Date: Thu, 03 Sep 2026 08:02:23 +0000
Message-ID: <557565.rc3922379293@nixpkgs.nixlore.dev>
In-Reply-To: <557565.rc3902488350@nixpkgs.nixlore.dev>
References: <557565@nixpkgs.nixlore.dev> <557565.rc3902488350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557565#discussion_r3922379293
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -164,6 +164,16 @@ with haskellLib;
>    # Test suite issues
>    #
>  
> +  # Tests import containers internals which changed in containers-0.8
> +  # https://github.com/Mikolaj/enummapset/issues/28
> +  enummapset = appendPatches [

> I think this override could have been in configuration-common.

Done in https://github.com/NixOS/nixpkgs/pull/521260/changes/3ad3df321381f763a9b8b72ca6099756ce894e44
