From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 12:37:45 +0000
Message-ID: <554040.rc3812988679@nixpkgs.nixlore.dev>
In-Reply-To: <554040.rc3811745091@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev> <554040.rc3811745091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#discussion_r3812988679
X-GitHub-Login: MattSturgeon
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

Could you elaborate a bit more?

- The CI team and formatting team have consistently advised _not_ running `nixfmt` directly:
  - it may be an out-of-sync version vs what's used in CI
  - additional formatters (like nixf-diagnise) may also be relevant
  - Therefore, it's best to run the actual treefmt config
- `nixfmt` is not pulled in as a script dependency (it's missing from the `nix-shell` shebang at the top)
  - Therefore, I cannot run the maintainers script without separately entering a shell with `nixfmt` available.
  - A quick way to tell if you've declared all dependencies is to add `--pure` to your `nix-shell` shebang.
    (I believe `getopt` is also undeclared, but I happened to have that installed on my system)
