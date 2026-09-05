From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sat, 05 Sep 2026 20:37:33 +0000
Message-ID: <560211.rc3941983730@nixpkgs.nixlore.dev>
In-Reply-To: <560211.rc3941875749@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.rc3941875749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3941983730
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

Hm, just tested it, your're right. I think the reason these are taken from the HLS overlay for ghc 9.6, 9.8 etc. (which this matches) is to avoid building them twice? This way they're only built once with the newer Cabal-related deps.
