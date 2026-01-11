From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.posix-waitpid: unbreak
Date: Sun, 11 Jan 2026 20:51:35 +0000
Message-ID: <478857.rc2680258103@nixpkgs.nixlore.dev>
In-Reply-To: <478857.patch.3d9b17a5d7cd@nixpkgs.nixlore.dev>
References: <478857@nixpkgs.nixlore.dev> <478857.patch.3d9b17a5d7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478857#discussion_r2680258103
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1704,6 +1740,22 @@ with haskellLib;
> [...]
> +      postPatch = ''
> +        substituteInPlace System/Posix/Waitpid.hs \
> +          --replace 'import System.Posix.Types (CPid)' \
> +                    'import System.Posix.Types (CPid(..))'
> +      '';
> +    }))
> +    doJailbreak
> +    unmarkBroken

Ah, sorry, didn't look at any closer at this part, yet. To unbreak the package, please remove it from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` - and then run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` (make sure to enter `nix-shell` in the nixpkgs repo first, to have `nixfmt` available).

This will then modify the hackage-packages.nix file accordingly. You can remove the `unmarkBroken`.
