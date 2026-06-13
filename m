From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate to by-name
Date: Sat, 13 Jun 2026 12:09:20 +0000
Message-ID: <529333.rc3407932908@nixpkgs.nixlore.dev>
In-Reply-To: <529333.patch.c88ffd2d5f6b@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev> <529333.patch.c88ffd2d5f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333#discussion_r3407932908
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tamarin-prover/package.nix b/pkgs/by-name/ta/tamarin-prover/package.nix
> @@ -8,11 +8,15 @@
> [...]
> +  graphviz-nox,
>    glibcLocales,
>  }:
>  
>  let
> +  # 2025-03-07: dependency fclabels doesn't compile with GHC >= 9.8
> +  # https://github.com/sebastiaanvisser/fclabels/issues/46
> +  haskellPackages = haskell.packages.ghc96;

Ditto
