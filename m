From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Sat, 28 Mar 2026 22:24:26 +0000
Message-ID: <504426.rc3005402767@nixpkgs.nixlore.dev>
In-Reply-To: <504426.rc3005378589@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.rc3005378589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3005402767
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -63,6 +63,10 @@ buildPythonPackage (finalAttrs: {
>        --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
>    '';
>  
> +  mesonFlags = [

`hostPlatform` will have a mess of boolean attributes like `sse4_aSupport`, `sse4_1Support`, `sse4_2Support`, `avxSupport`, `avx2Support`, `avx512Support`, ad nauseam. So to do this — which I would be delighted if you did, but am by no means expecting you to do — you'd have to translate between the feature strings NumPy is expecting, [documented here](https://numpy.org/devdocs//reference/simd/build-options.html#supported-cpu-features-by-architecture), and the attribute names on `hostPlatform`. The result might be something like:

```
mesonFlags =
  let
    # Map from NumPy CPU feature flags to attribute prefixes for stdenv.hostPlatform.
    # See https://numpy.org/devdocs//reference/simd/build-options.html#supported-cpu-features-by-architecture
    featureMap = {
      avx512f = "avx512";
      sse3 = "sse3";
      # ...
    };
    features = builtins.attrNames (lib.filterAttrs (_: x: stdenv.hostPlatform."${x}Support" or false) featureMap);
  in
  [
    "-Dcpu-baseline=${if features == [ ] then "none" else lib.concatStringsSep "," features}"
  ];
```
