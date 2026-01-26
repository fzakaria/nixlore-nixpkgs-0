From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: adjust overrides to stack 3.9.1
Date: Mon, 26 Jan 2026 10:19:09 +0000
Message-ID: <483395.rc2727055945@nixpkgs.nixlore.dev>
In-Reply-To: <483395.rc2724391943@nixpkgs.nixlore.dev>
References: <483395@nixpkgs.nixlore.dev> <483395.rc2724391943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483395#discussion_r2727055945
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -68,6 +68,46 @@ in
> [...]
> +          self.Cabal_3_14_2_0
> +        ];
> +        # We need to tell GHC to ignore the Cabal core libraries while compiling Setup.hs
> +        # ATTN: This effectively assumes we are using GHC 9.10.3 since we need to give a
> +        # specific Cfabal version
> +        preCompileBuildDriver = ''
> +          ${drv.preCompileBuildDriver or ""}
> +          setupCompileFlags="-hide-package Cabal-syntax-3.12.1.0 $setupCompileFlags "

Without Cabal, we can't solve constraints, but here we are building our point of interaction with Cabal.
