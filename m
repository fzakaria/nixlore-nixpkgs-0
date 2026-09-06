From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sun, 06 Sep 2026 09:54:53 +0000
Message-ID: <560211.rc3943599696@nixpkgs.nixlore.dev>
In-Reply-To: <560211.rc3943555491@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.rc3943555491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3943599696
X-GitHub-Login: wolfgangwalther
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

Hm, not sure whether that would lead to problems with 9.14.1 vs. 9.14.2 - I assume the latter ships 3.16.1.0 (?), but `cabal-install` needs to match these exactly. So we'd need to start making this conditional on the minor version of GHC as well...
