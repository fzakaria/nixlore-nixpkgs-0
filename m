From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5.out: remove reference to gcc wrapper
Date: Tue, 08 Dec 2026 09:56:02 +0000
Message-ID: <598639.rc4838931928@nixpkgs.nixlore.dev>
In-Reply-To: <598639.rc4822813482@nixpkgs.nixlore.dev>
References: <598639@nixpkgs.nixlore.dev> <598639.rc4822813482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598639#discussion_r4838931928
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
> @@ -194,12 +196,23 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
>        with stdenv.hostPlatform; !(isDarwin && isx86_64)
>      ))
> +
> +    (lib.cmakeFeature "HDF5_H5CC_CXX_COMPILER" "c++")
> +    (lib.cmakeFeature "HDF5_H5CC_C_COMPILER" "cc")

With the patch in its current form, `out` is clear of any gcc-wrapper dependencies. Only `bin` still depends on it through the h5 compiler wrappers. 
I think we should move the compiler wrappers (h5cc, h5c++) to `dev` instead. That would solve the problem.

Some background: other packages from the scientific ecosystem follow a similar pattern (e.g. pmix, mpi). These packages also provide their own compiler wrappers. There the convention is to point the default to the full nix store path and move the compiler wrappers (e.g. mpicc, mpic++) into the dev outputs. This will yield consistent results, even if a user on a non-NixOS system uses these wrappers in a development environment.

```
+  postInstall = ''
+    moveToOutput "bin/h5cc" "''${!outputDev}"
+    moveToOutput "bin/h5c++" "''${!outputDev}"
+  '';
```
