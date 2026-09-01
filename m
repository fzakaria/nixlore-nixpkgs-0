From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc914.enummapset: fix tests with containers 0.8, adopt
Date: Tue, 01 Sep 2026 08:58:02 +0000
Message-ID: <557565.rc3902488350@nixpkgs.nixlore.dev>
In-Reply-To: <557565.patch.179eff555391@nixpkgs.nixlore.dev>
References: <557565@nixpkgs.nixlore.dev> <557565.patch.179eff555391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557565#discussion_r3902488350
X-GitHub-Login: sternenseemann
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

I think this override could have been in configuration-common.
