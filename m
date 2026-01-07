From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Wed, 07 Jan 2026 12:46:25 +0000
Message-ID: <447752.rc2668296247@nixpkgs.nixlore.dev>
In-Reply-To: <447752.rc2668252835@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.rc2668252835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2668296247
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1540,6 +1547,11 @@ let
>  
>          # Enable Intel Turbo Boost Max 3.0
>          INTEL_TURBO_MAX_3 = yes;
> +      }
> +      // lib.optionalAttrs (stdenv.hostPlatform.isPower64) {
> +        # avoid driver/FS trouble arising from unusual page size
> +        PPC_64K_PAGES = no;
> +        PPC_4K_PAGES = yes;

Ah okay, if it's already how ppce64le does it then makes sense to be consistent.
