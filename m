From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Wed, 01 Apr 2026 11:25:05 +0000
Message-ID: <504426.rc3021461886@nixpkgs.nixlore.dev>
In-Reply-To: <504426.rc3014609043@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.rc3014609043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3021461886
X-GitHub-Login: doronbehar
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

> Maybe we can agree that we state that numpy builds with optimisations according to our experiments? Could also link [this issue](https://github.com/numpy/numpy/issues/31073) in numpy, which will hopefully receive an official response from a numpy maintainer at some point.

I agree, and since @azban has been through a lot of review rounds, I'll do it myself.
