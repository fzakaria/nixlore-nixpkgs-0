From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Fri, 21 Nov 2025 16:46:22 +0000
Message-ID: <462761.rc2550376283@nixpkgs.nixlore.dev>
In-Reply-To: <462761.rc2543356200@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.rc2543356200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2550376283
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
> @@ -34,18 +32,36 @@ let
> [...]
> -        # cudaPackages = cudaPackages_x
> -        ${cudaPackagesUnversionedName} = final.${cudaPackagesMajorVersionedName};
> -      }
> -    );
> +    if
> +      # If the default CUDA package set is the same as the one we're constructing, pass through pkgs unchanged.
> +      # This is a handy speedup for cases where we're using the default CUDA package set and don't need to pay for
> +      # a re-instantiation of Nixpkgs.

> It was a good hammer to stop the leakage at the time, while not rushing any overly fragile constructions.

Without a deep-override mechanism, any approach which does not construct a coherent package set is going to be fragile because we're relying on *people* to do the right thing. Threading through overrides is tedious (need to pass the overrides along through consumers which don't directly use CUDA because some of their dependencies might) and error-prone (can't forget to override packages used when templating strings or drawn from package sets like `python3Packages`).

> There's a tool for that, `overlays`?

Overlays are unhelpful here for precisely the same reason `cudaPackages.pkgs` is useful beyond just preventing package set leakage: overlays need to be created ahead of time, while `cudaPackages.pkgs` does not.
