From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sun, 06 Sep 2026 09:56:05 +0000
Message-ID: <560211.rc3943601980@nixpkgs.nixlore.dev>
In-Reply-To: <560211.rc3941875749@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.rc3941875749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3943601980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -101,8 +101,40 @@ with haskellLib;
> [...]
> +          refact = null;
> +          # stylish-haskell does not support GHC 9.14, yet:
> +          # https://github.com/haskell/haskell-language-server/blob/5ce2a847d255ce6f420da49771711a89eee78541/haskell-language-server.cabal#L1544-L1546
> +          stylish-haskell = null;
> +        };
> +      in
> +      lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
> +        fourmolu = doDistribute self.fourmolu_0_20_1_0;

Sure, because we don't build the whole package set for GHC 9.14 on hydra. Although `haskell.packages.ghc914.haskell-language-server` should be cached, right? So if ormolu and fourmolu use the same build, you get caching for that attribute for free as well.
