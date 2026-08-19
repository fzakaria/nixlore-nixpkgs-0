From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 17:47:02 +0000
Message-ID: <554040.rc3815387483@nixpkgs.nixlore.dev>
In-Reply-To: <554040.rc3811745091@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev> <554040.rc3811745091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3815387483
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -102,7 +102,7 @@ run_hackage2nix
>  
>  fi
>  
> -nixfmt pkgs/development/haskell-modules/hackage-packages.nix
> +nix-shell --run 'treefmt pkgs/development/haskell-modules/hackage-packages.nix'

IIRC, we deliberately called `nixfmt` here, because we couldn't do the "add the right thing to the nix-shell shebang" dance, when that was still a thing. That's because we need to depend on the current state of the branch on the shebang, to get latest cabal2nix-unstable. This conflicted with the need to pull nixfmt from CI's pinned commit.

We have basically been running with the assumption that you have entered `nix-shell`, before running this script.

However, the `nix-shell --run treefmt ..` call should probably work, I don't immediately see anything wrong with it.
