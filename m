From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Fri, 21 Nov 2025 03:12:09 +0000
Message-ID: <462761.rc2548396431@nixpkgs.nixlore.dev>
In-Reply-To: <462761.rc2543356200@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.rc2543356200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2548396431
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

> Are we going to remove cudaPackages_*?

No, I don't think that'd be realistic =\ tensorflow...

> no other way to avoid package set leakage [...] detect leakage after the fact

AFAICT the leakage occurs through a small number of exceptional cyclic dependencies (`ucc`, `ucx`, primarily), which I think we should handle explicitly... correctness-by-construction is desirable, but it's also desirable for pythonXXPackages where we can't follow the same one-more-instance approach due to scale. I don't feel like this is the way. It was a good hammer to stop the leakage at the time, while not rushing any overly fragile constructions.

> matrix builds of packages against different versions of CUDA

There's a tool for that, `overlays`?
