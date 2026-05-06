From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 06 May 2026 19:45:07 +0000
Message-ID: <505221.rc3197027704@nixpkgs.nixlore.dev>
In-Reply-To: <505221.patch.3a3c64ff7b6a@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.patch.3a3c64ff7b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3197027704
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3905,3 +3905,42 @@ with haskellLib;
> [...]
>    }
>  )
> +
> +# 2026-04-01: IHP packages need hasql >= 1.10 (via hasql-mapping).
> +# hasql-mapping is still broken in broken.yaml; other tweaks for the hasql 1.10 stack
> +# (dontCheck for tests that need a live PostgreSQL) live in configuration-nix.nix.
> +// {
> +  hasql-mapping = unmarkBroken super.hasql-mapping;

If it doesn't fail in the package set, remove it from `broken.yaml`. Otherwise this should be moved into the overlay since it's specific to version resolution.
