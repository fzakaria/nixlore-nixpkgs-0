From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 30 Oct 2025 18:00:48 +0000
Message-ID: <437723.rc2479031013@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2402957889@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2402957889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2479031013
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -436,9 +436,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      # They comment two licenses: GPLv2 and Blender License, but they
>      # say: "We've decided to cancel the BL offering for an indefinite period."
>      # OptiX, enabled with cudaSupport, is non-free.
> -    license =
> -      with lib.licenses;
> -      [ gpl2Plus ] ++ lib.optional cudaSupport (unfree // { shortName = "NVidia OptiX EULA"; });
> +    license = with lib.licenses; [ gpl2Plus ] ++ lib.optional cudaSupport nvidiaCudaRedist;

https://developer.download.nvidia.com/designworks/DesignWorks_SDKs_Samples_Tools_License_distrib_use_rights_2017_06_13.pdf if https://forums.developer.nvidia.com/t/optix-7-3-licensing-requirements/196368/5 is still valid
