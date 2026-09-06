From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sun, 06 Sep 2026 09:33:19 +0000
Message-ID: <560211.rc3943555491@nixpkgs.nixlore.dev>
In-Reply-To: <560211.patch.35bbabcc81d8@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.patch.35bbabcc81d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3943555491
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -101,8 +101,40 @@ with haskellLib;
> [...]
>  
> -  ormolu = doDistribute self.ormolu_0_9_0_0;
> -  fourmolu = doDistribute self.fourmolu_0_20_1_0;
> +  inherit
> +    (
> +      let
> +        hls_overlay = lself: lsuper: {
> +          Cabal-syntax = lself.Cabal-syntax_3_16_1_0;

Do we need 3.16.1.0 specifically? Core package should be 3.16.0.0 for GHC 9.14.1 already.
