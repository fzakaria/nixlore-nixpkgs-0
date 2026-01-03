From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zfp with cuda, a dependency of freecad
Date: Sat, 03 Jan 2026 00:15:24 +0000
Message-ID: <475536.c3706517412@nixpkgs.nixlore.dev>
In-Reply-To: <475536@nixpkgs.nixlore.dev>
References: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536#issuecomment-3706517412
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't run cuda and thus can't really test all of this stuff. I thought cuda was just generally broken with gcc 15 though?

IIRC CUDA 12 ([which is the default at the moment](https://github.com/NixOS/nixpkgs/blob/a6f35688106337a9eecfdc17c987f1e9fbbecf50/pkgs/top-level/all-packages.nix#L2370)) only supports up to GCC 14. It does build with CUDA 13 & GCC 15, though the dropped architectures need to be removed from `CMAKE_CUDA_FLAGS`:

```diff
diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index fffc9ccd8db1..1ff4638faa71 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   # NB: not in cmakeFlags due to https://github.com/NixOS/nixpkgs/issues/114044
   preConfigure = lib.optionalString enableCuda ''
     cmakeFlagsArray+=(
-      "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
+      "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
     )
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 200bb64670e8..a2c080d6610f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14063,4 +14063,9 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  zfp = callPackage ../by-name/zf/zfp/package.nix {
+    inherit (cudaPackages_13) cudatoolkit;
+    # stdenv = if config.cudaSupport && stdenv.cc.isGNU then gcc14Stdenv else stdenv;
+  };
 }
```
