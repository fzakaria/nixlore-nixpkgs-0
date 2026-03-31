From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Tue, 31 Mar 2026 09:19:32 +0000
Message-ID: <504426.rc3014609043@nixpkgs.nixlore.dev>
In-Reply-To: <504426.patch.04acd24d8181@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.patch.04acd24d8181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3014609043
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

1. Put the comment near the relevant meson flag, as it is relevant only to it - leave room for potential future flags and comments.
2. Nit: Note your comment exceeds the common 80 characters per line idiom.
3. Use `lib.mesonOption`.
4. What's missing for me in the current comment is the mention of the idea of setting explicit cpu-baseline argument based upon `hostPlatform` attributes.
5. I'm not sure the sentence _This will still build optimizations_ is correct, so I removed it in the suggestion below. If you'd convince me it is correct of course we can bring it back.

```suggestion
  mesonFlags = 
    # This is required to support CPUs with feature-sets earlier than x86-64-v2
    # (before 2009). See:
    #
    #  - https://github.com/NixOS/nixpkgs/issues/496822
    #  - https://numpy.org/devdocs/reference/simd/build-options.html
    #
    # NOTE: It is possible to enable CPU features based upon attributes defined
    # in `lib/systems/architectures.nix`, but that might trigger tons of
    # rebuilds on old x86_64 CPU machines, and it will be too complex for
    # maintenance.
    (lib.mesonOption "cpu-baseline" "none")
```
