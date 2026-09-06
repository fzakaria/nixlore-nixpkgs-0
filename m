From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc914.haskell-language-server: fix build
Date: Sun, 06 Sep 2026 09:57:44 +0000
Message-ID: <560211.rc3943605358@nixpkgs.nixlore.dev>
In-Reply-To: <560211.rc3941875749@nixpkgs.nixlore.dev>
References: <560211@nixpkgs.nixlore.dev> <560211.rc3941875749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560211#discussion_r3943605358
X-GitHub-Login: sternenseemann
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

That's all true, though I think achieving sharing between the HLS `scope` and the top level attribute is not feasible unfortunately.
