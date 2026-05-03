From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Sun, 03 May 2026 11:35:09 +0000
Message-ID: <452306.rc3178046097@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.6014579a9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3178046097
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -218,6 +218,27 @@ if [[ -e @out@/nix-support/add-local-cc-cflags-before.sh ]]; then
>      source @out@/nix-support/add-local-cc-cflags-before.sh
>  fi
>  
> +if [ "@isFlang@" = 1 ]; then
> +    # Nix's reproducible-build hook injects -frandom-seed=..., but flang does
> +    # not currently accept that option. Strip it here so the wrapper remains
> +    # deterministic without surfacing a spurious flang driver failure.

This is still silently stripping an argument.  Is it right for the wrapper to be looking at NIX_CFLAGS_COMPILE at all?  Shouldn't it use NIX_FFLAGS_COMPILE or something?  We already have NIX_GNATFLAGS_COMPILE as well, for precedent.
