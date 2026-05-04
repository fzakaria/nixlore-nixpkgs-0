From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 04 May 2026 10:11:59 +0000
Message-ID: <452306.rc3180796720@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc3178046097@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc3178046097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3180796720
X-GitHub-Login: Acture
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

Switched.
