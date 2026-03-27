From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 27 Mar 2026 00:04:08 +0000
Message-ID: <503891.rc2998326226@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#discussion_r2998326226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -66,46 +68,50 @@ effectiveStdenv.mkDerivation rec {
> [...]
> -    "MY_METIS_LIB=-lmetis"
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=${placeholder "dev"}/include"
> +    # For this package, we turn off python bindings
> +    "-DSUITESPARSE_USE_PYTHON=OFF"
> +    "-DBLAS_LIBRARIES=${blas}/lib/libblas${effectiveStdenv.hostPlatform.extensions.sharedLibrary}"
> +    "-DLAPACK_LIBRARIES=${lapack}/lib/liblapack${effectiveStdenv.hostPlatform.extensions.sharedLibrary}"

```suggestion
    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" (placeholder "out"))
    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" (placeholder "dev"))
    # For this package, we turn off python bindings
    (lib.cmakeBool "SUITESPARSE_USE_PYTHON" false)
    (lib.cmakeFeature "BLAS_LIBRARIES" "${lib.getLib blas}/lib/libblas${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
    (lib.cmakeFeaure "${lib.getLib lapack}/lib/liblapack${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
```

Also, aren't `CMAKE_INSTALL_PREFIX` and `CMAKE_INSTALL_INCLUDEDIR` set by Nix's cmake?
