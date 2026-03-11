From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc902Binary: fix evaluation of package set
Date: Wed, 11 Mar 2026 15:10:49 +0000
Message-ID: <496292.rc2919041154@nixpkgs.nixlore.dev>
In-Reply-To: <496292.patch.79a87d675077@nixpkgs.nixlore.dev>
References: <496292@nixpkgs.nixlore.dev> <496292.patch.79a87d675077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496292#discussion_r2919041154
X-GitHub-Login: wolfgangwalther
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

Is `ghc-experimental` correct? This line only appears in `configuration-ghc-9.10.x.nix` and up, so far, but not 9.4, 9.6 or 9.8 - which makes me believe it's wrong here, too?

(or otherwise it's missing elsewhere, but then I don't get why it'd be added to every file instead)
