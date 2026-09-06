From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sun, 06 Sep 2026 09:56:34 +0000
Message-ID: <560211.rc3943602912@nixpkgs.nixlore.dev>
In-Reply-To: <560211.rc3943555491@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.rc3943555491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3943602912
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

Right. Maybe we can drop 9.14.1 at some point in the future and use the core package then. OTOH not a big deal since this overlay needs to exist either way.
