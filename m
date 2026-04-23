From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix lib lookups
Date: Thu, 23 Apr 2026 22:38:57 +0000
Message-ID: <512828.rc3134318792@nixpkgs.nixlore.dev>
In-Reply-To: <512828.rc3134276215@nixpkgs.nixlore.dev>
References: <512828@nixpkgs.nixlore.dev> <512828.rc3134276215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512828#discussion_r3134318792
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
> @@ -90,28 +105,38 @@ buildPythonPackage (finalAttrs: {
>      cudaPackages.libcufile # cufile.h
>    ];
>  
> +  pythonRemoveDeps = [
> +    # We circumvent cuda_pathfinder to localize nvidia libs with patches
> +    "cuda-pathfinder"

Well, more useless than broken. I think that the right design is to circumvent it in packages that usually use it.
Patching `cuda-pathfinder` in a generic way would bake all (and I mean all) the cuda libs in `cuda-pathfinder`'s closure. This does not look like the proper decision.

Now, on having it at all in nixpkgs, it can serve as a placeholder, but most importantly it can help find cuda stuff on non-NixOS hosts.
