From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: fix runtime errors
Date: Sat, 20 Dec 2025 10:17:52 +0000
Message-ID: <472543.rc2637024610@nixpkgs.nixlore.dev>
In-Reply-To: <472543.patch.6db84085ed3d@nixpkgs.nixlore.dev>
References: <472543@nixpkgs.nixlore.dev> <472543.patch.6db84085ed3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472543#discussion_r2637024610
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
> @@ -151,6 +151,12 @@ stdenv.mkDerivation (finalAttrs: {
>      mesa
>    ];
>  
> +  hardeningDisable = [
> +    # Do not remove without testing properly,
> +    # without it produces errors during runtime

```suggestion
    # Removing this breaks GLAMOR due to failing to find libgbm symbols at runtime: 
    # Failed to load /...modesetting_drv.so: /...modesetting_drv.so: undefined symbol: gbm_bo_get_plane_count
    # This is likely some load order weirdness, but we don't have a better solution for now.
    # FIXME: fix this properly.
```
