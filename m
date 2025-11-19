From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Wed, 19 Nov 2025 19:52:45 +0000
Message-ID: <462761.rc2543356200@nixpkgs.nixlore.dev>
In-Reply-To: <462761.patch.2b4578f6e26e@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.patch.2b4578f6e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2543356200
X-GitHub-Login: SomeoneSerge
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

Fwiw now that we're dropping multi-versioned attributes, there's no reason for this to exist except `ucx`, which can and should also be fixed. I think we should remove `cudaPackages.pkgs`
