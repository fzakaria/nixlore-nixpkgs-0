From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc914.enummapset: fix tests with containers 0.8, adopt
Date: Tue, 01 Sep 2026 10:15:13 +0000
Message-ID: <557565.rc3903086553@nixpkgs.nixlore.dev>
In-Reply-To: <557565.rc3902488350@nixpkgs.nixlore.dev>
References: <557565@nixpkgs.nixlore.dev> <557565.rc3902488350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557565#discussion_r3903086553
X-GitHub-Login: ilkecan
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

The reason I added the override to ghc-9.14.x rather than common was, the problem is only with containers-0.8 (or rather >0.8). `ghc914` ships with `containers-0.8` while `ghc912` has `containers-0.7`. Consequently the build was only failing on 9.14. So I thought this was only necessary in here; but let me know if you still think this should be in common and I can create a new PR to move it there.
