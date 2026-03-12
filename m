From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc902Binary: fix evaluation of package set
Date: Thu, 12 Mar 2026 22:37:34 +0000
Message-ID: <496292.rc2927790866@nixpkgs.nixlore.dev>
In-Reply-To: <496292.rc2919041154@nixpkgs.nixlore.dev>
References: <496292@nixpkgs.nixlore.dev> <496292.rc2919041154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496292#discussion_r2927790866
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -37,4 +37,17 @@ self: super: {
> [...]
> +  # or Hackage released version for (though they may not build).
> +  Cabal-syntax = self.Cabal-syntax_3_6_0_0;
> +  semaphore-compat = self.semaphore-compat_1_0_0;
> +  os-string = self.os-string_2_0_10;
> +
> +  # core pkgs on later GHCs we can't provide at all
> +  system-cxx-std-lib = null;
> +  ghc-experimental = null;

I guess in the cases where the package is so closely tied to GHC that it's impossible to polyfill it, we could move them into -common or so, but I'm not sure how much that helps.

We need to set the core pkgs to `null` the list of which depends on the GHC version. We ideally want to polyfill the ones a specific GHC version doesn't have compared to the default (!) GHC which is also sort of specific.

Most of the trouble with this stuff is that some stuff only depends on the GHC version itself, but some on the version used as a reference for package set generation.
