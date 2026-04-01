From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Wed, 01 Apr 2026 00:05:53 +0000
Message-ID: <504426.rc3019060850@nixpkgs.nixlore.dev>
In-Reply-To: <504426.rc3014609043@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.rc3014609043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3019060850
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -63,6 +63,16 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  # This is required to support CPUs with feature-sets earlier than x86-64-v2. This will still build
> +  #  optimizations for newer features, but allow for importing with older machines. A future optimization
> +  #  would check the supported features for a given machine, and build the package with a more recent baseline.
> +  #  See for more information:
> +  #    https://github.com/NixOS/nixpkgs/issues/496822
> +  #    https://numpy.org/devdocs//reference/simd/build-options.html#cpu-build-options
> +  mesonFlags = [
> +    "-Dcpu-baseline=none"

https://github.com/NixOS/nixpkgs/pull/504426#issuecomment-4151533111

This comment shows that specifying `cpu-baseline=none` builds baseline, v2 and v3.

Thanks for the pointer about 80 column-width comments. I was matching the comment from above, but will stick to that going forward.

Other comments and suggestions make sense. I'll make those and add back in the removed bit, unless we have a different understanding of what's going on and it should be removed or clarified.
