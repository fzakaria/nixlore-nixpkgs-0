From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Thu, 20 Nov 2025 13:55:20 +0000
Message-ID: <462761.rc2546165248@nixpkgs.nixlore.dev>
In-Reply-To: <462761.rc2543356200@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.rc2543356200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2546165248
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

Are we going to remove `cudaPackages_*`? If not, I think it needs to stay, as there's no other way to avoid package set leakage.

Alternatively, I'd be okay with a check which does something like the following:

- Create a derivation which includes all the members of the CUDA package set
- Check the reference graph of that derivation to ensure that the only occurrences of store paths matching `-cuda[[:digit:]]+\.[[:digit:]]+-` match the `cudaNamePrefix` of the current CUDA package set

That would allow us to detect leakage after the fact, but then we lose the "correct by construction" approach we have here.

So long as we run that regularly I'd be **more** okay with us losing `pkgs`, but still not thrilled about it since it provides a very nice way for me to do matrix builds of packages against different versions of CUDA through shell expansion (e.g., `nix build --impure .#cudaPackages{,_12_{6,8,9},_13_0}.pkgs.python3Packages.torch`).
