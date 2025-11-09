From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc902Binary: fix the eval
Date: Sun, 09 Nov 2025 17:39:20 +0000
Message-ID: <460053.rc2508212950@nixpkgs.nixlore.dev>
In-Reply-To: <460053.patch.eba8164d0c53@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev> <460053.patch.eba8164d0c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053#discussion_r2508212950
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -1,12 +1,13 @@
> [...]
>  self: super: {
>    # Disable GHC 9.0.x core libraries.
>    array = null;
>    base = null;
>    binary = null;
>    bytestring = null;
>    Cabal = null;
> +  Cabal-syntax = null;

You'll need to reintroduce the polyfill package for this via `configuration-hackage2nix/main.yaml`.

```suggestion
  Cabal-syntax = self.Cabal-syntax_3_6_0_0;
```
