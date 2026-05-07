From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Thu, 07 May 2026 06:31:17 +0000
Message-ID: <505221.rc3199333619@nixpkgs.nixlore.dev>
In-Reply-To: <505221.rc3197027704@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.rc3197027704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3199333619
X-GitHub-Login: mpscholten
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

thanks, moved it to `ihpHasqlScope` 👍 (hasql-mapping requires hasql 1.10, so it only builds in the ihp env and fails on the global haskellPackages)
