From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Sat, 20 Sep 2025 21:44:42 +0000
Message-ID: <437723.rc2365841882@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2361011957@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2361011957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2365841882
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -311,6 +357,8 @@ in
>      warnings = optionals config.warnUndeclaredOptions (
>        mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or { }
>      );
> +
> +    allowlistedLicenses = lib.mkIf config.cudaSupport cudaLicenses;

> Sorry, I think we should never implicitly override or auto-complete user's consent choices, with the obvious exception of the "free" software licenses.

It would be explicit given the licenses accepted are documented in the description of the `cudaSupport` option.

> ... it should only be possible to set these options once at the top-level, and never from the imported code.

That is the case with Nixpkgs variants, as only they have access to `nixpkgsFun`. They exist purely as convenience attributes and avoid the need to maintain a bunch of different Nixpkgs config expressions (which can only be used one at a time and require impurity to do so).

> Importantly, if we ever call `nixpkgsFun` with extended `allow*` definitions, we're no longer able to prove that `pkgs` does not depend on any of `pkgs{Unfree,Insecure,Broken}`.

It is still possible to prove this, but it would require more work (an expression or script which runs over the closure given `meta` has all the data necessary to determine that) given evaluation won’t fail with an error. I agree that is concerning and problematic.

> "Implicitly overriding user's consents" is what an expression `pkgs.pkgsCuda.blender` would do with this change.

I think it was a mistake to add `pkgsCuda` and `pkgsForCudaArch` as Nixpkgs variants as they are -- the packages which they should enable evaluating and building (those which require CUDA) don't evaluate or build without providing external configuration (e.g., a `config` with `allowUnfree`, `allowUnfreePredicate`, or `allowlistedLicenses`).

I understand that I'm not representative of most users of the Nixpkgs CUDA packaging. I do, however, think most users are surprised that enabling `cudaSupport` isn't enough to evaluate or build anything relying on CUDA.

`pkgs.pkgsCuda.blender` would evaluate and build with this change.

> Following this logic, and ignoring the scoping concerns, you could introduce an explicit `allowUnfree` (`allowNvidia`) step into the path: https://github.com/NixOS/nixpkgs/pull/435082.

The discussion in that PR is interesting, thank you for the reference. At least as implemented currently using `nixpkgsFun`, chaining the builder pattern creates $O(n)$ instantiations of Nixpkgs, but I suppose that'd be re-architected if pursuing such an interface.

> To be completely frank, though, I do not believe that it's for Nixpkgs to be solving Flakes problems in the first place.

I agree; I think it's unfortunate that the UX is abysmal for anything which requires more than the default configuration.

I also think that we should be aiming to make the majority of use-cases just work; I think that if a user wants to build a package with CUDA, there should be an easy way to make that happen.

I don't think it's easy to create or maintain different `config` expressions, or use `--impure` and lose out on evaluation caching, or become familiar with every NVIDIA license required by the closure of the package they care about.

I do think this PR would make it easy for most people to use `pkgsCuda`.
