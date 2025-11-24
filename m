From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: _ prefix attribute names that would need quoting
Date: Mon, 24 Nov 2025 22:09:23 +0000
Message-ID: <453366.rc2557867652@nixpkgs.nixlore.dev>
In-Reply-To: <453366.rc2556075363@nixpkgs.nixlore.dev>
References: <453366@nixpkgs.nixlore.dev> <453366.rc2556075363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453366#discussion_r2557867652
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1531,6 +1531,18 @@ builtins.intersectAttrs super {
>      };
>    }) (enableSeparateBinOutput super.cabal2nix-unstable);
>  
> +  # Cabal doesn't allow us to properly specify the test dependency
> +  # on nix-instantiate(1). Even though we're just evaluating pure code,
> +  # it absolutely wants to write to disk.

I tested it, but `nix-instantiate` still tries to create profiles, so I didn't bother adding it. I mean, `--readonly-mode` just tells it not to write anything to the store when it would have to, but this is never the case in the test suite.
