From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:52:14 +0000
Message-ID: <437723.rc2403021681@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2403021681
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      # };
> +      # backendGccStdenv = finalCudaPackages.callPackage ./packages/backendStdenv.nix {
> +      #   stdenv = pkgs'.gccStdenv;
> +      # };
> +
> +      # Must be constructed without `callPackage` to avoid replacing the `override` attribute with that of
> +      # `callPackage`'s.
> +      buildRedist = import ./buildRedist {

Since everywhere it's used we're call-packaging it, does it matter if the override is clobbered? I think not. Move it back into the packages directory.

But the packages directory contains only packages... perhaps instead I should move backendStdenv out of packages?
