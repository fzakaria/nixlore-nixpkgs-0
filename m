From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc902Binary: fix evaluation of package set
Date: Wed, 11 Mar 2026 18:49:07 +0000
Message-ID: <496292.rc2920304556@nixpkgs.nixlore.dev>
In-Reply-To: <496292.rc2919041154@nixpkgs.nixlore.dev>
References: <496292@nixpkgs.nixlore.dev> <496292.rc2919041154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496292#discussion_r2920304556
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

So, do I understand correctly that we should technically add this for every `configuration-ghc-xxx` file?

And if the answer is yes: Why do we add these things in `configuration-ghc-xxx` in the first place, and not in something like `-common`?
