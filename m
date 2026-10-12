From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.warp-lang: 1.15.0 -> 1.18.0
Date: Mon, 12 Oct 2026 15:11:25 +0000
Message-ID: <573244.patch.b34f16b02cfd@nixpkgs.nixlore.dev>
In-Reply-To: <573244@nixpkgs.nixlore.dev>
References: <573244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573244/commits/b34f16b02cfde0f7285f5eeadc0844dce45411f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/warp/compare/v1.15.0...v1.18.0

Changelog: https://github.com/NVIDIA/warp/blob/v1.18.0/CHANGELOG.md
---
 .../python-modules/warp-lang/default.nix      | 73 ++++++++-----------
 .../python-modules/warp-lang/libmathdx.nix    | 71 +++++++++++-------
 pkgs/top-level/python-packages.nix            |  9 +--
 3 files changed, 80 insertions(+), 73 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 0aab14898d9e..d99f1e2c3530 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -5,12 +5,12 @@
   cudaPackages,
   callPackage,
   fetchFromGitHub,
-  fetchpatch,
   jax,
   lib,
   symlinkJoin,
-  llvmPackages, # llvm 21, matching warp's build-from-source LLVM (see python-packages.nix)
+  llvmPackages, # llvm 22, matching warp's build-from-source LLVM (see python-packages.nix)
   numpy,
+  pillow,
   pkgsBuildHost,
   python,
   runCommand,
@@ -45,7 +45,7 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "warp-lang";
-  version = "1.15.0";
+  version = "1.18.0";
   pyproject = true;
 
   # TODO(@connorbaker): Some CUDA setup hook is failing when __structuredAttrs is false,
@@ -57,21 +57,9 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XHgurCEbsFqgJIW5gfP8H3UYInrpP0VKl1D/Qnvb8c4=";
+    hash = "sha256-RAgOW3tXaO+OHAAW1Kq8dTvHCgSBgY0AOQpSSxRtWbc=";
   };
 
-  patches = [
-    # Fix dangling-reference bugs in clang.cpp's LLVM 21 path that segfault when JIT-compiling any
-    # CPU kernel. Also folds in the LLVM 19+ getHostCPUFeatures() guard we used to patch locally.
-    # Fixed upstream after v1.15.0: https://github.com/NVIDIA/warp/pull/1645
-    # TODO: drop once part of a tagged release.
-    (fetchpatch {
-      name = "fix-diagnostics-lifetime-llvm21.patch";
-      url = "https://github.com/NVIDIA/warp/commit/309c6147a6d19c3a01159a145d50c56ec1f34101.patch";
-      hash = "sha256-KZ7X7CViYol+XPK8Z7rQoaI8ccTfaTK8o5zGubGvjHA=";
-    })
-  ];
-
   postPatch = ''
     nixLog "patching $PWD/build_llvm.py to remove pre-C++11 ABI flag"
     substituteInPlace "$PWD/build_llvm.py" \
@@ -106,28 +94,17 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     substituteInPlace "$PWD/warp/_src/build_dll.py" \
       --replace-fail "clang++" "${effectiveStdenv.cc}/bin/cc"
   ''
-  + lib.optionalString standaloneSupport (
-    ''
-      substituteInPlace "$PWD/warp/_src/build_dll.py" \
-        --replace-fail \
-          'warp_home_path.parent, "external", "llvm-project", "out", "install", f"{mode}-{arch}", "include"' \
-          '"${lib.getDev llvmPackages.llvm}", "include"' \
-        --replace-fail \
-          'warp_home_path.parent, "_build", "host-deps", "llvm-project", f"release-{arch}", "include"' \
-          '"${lib.getDev llvmPackages.libclang}", "include"'
-    ''
-    # Warp expects to find static LLVM/Clang archives in the LLVM lib directory and links against
-    # every one it finds.
-    # Nixpkgs only ships the shared libraries, so link against those (plus zlib, which libLLVM
-    # depends on) instead.
-    + ''
-      nixLog "patching $PWD/build_llvm.py to link against nixpkgs' shared LLVM/Clang libraries"
-      substituteInPlace "$PWD/build_llvm.py" \
-        --replace-fail \
-          'libs = [f"-l{lib[3:-2]}" for lib in libs if os.path.splitext(lib)[1] == ".a"]' \
-          'libs = ["-lclang-cpp", "-lLLVM", "-lz"]'
-    ''
-  )
+  # Warp expects to find static LLVM/Clang archives in the LLVM lib directory and links against
+  # every one it finds.
+  # Nixpkgs only ships the shared libraries, so link against those (plus zlib, which libLLVM
+  # depends on) instead.
+  + lib.optionalString standaloneSupport ''
+    nixLog "patching $PWD/build_llvm.py to link against nixpkgs' shared LLVM/Clang libraries"
+    substituteInPlace "$PWD/build_llvm.py" \
+      --replace-fail \
+        'libs = [f"-l{lib[3:-2]}" for lib in libs if os.path.splitext(lib)[1] == ".a"]' \
+        'libs = ["-lclang-cpp", "-lLLVM", "-lz"]'
+  ''
   # Patch build_dll.py to use our gencode flags rather than NVIDIA's very broad defaults.
   + lib.optionalString cudaSupport (
     let
@@ -147,14 +124,15 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     ''
     # Patch build_dll.py to use dynamic libraries rather than static ones.
     # NOTE: We do not patch the `nvptxcompiler_static` path because it is not available as a dynamic library.
+    # NOTE: libmathdx is kept static as its shared library (>= 0.4) exports the symbols of its bundled libstdc++,
+    # which would then shadow warp's own static libstdc++ and break e.g. std::ostream number formatting.
     + ''
       nixLog "patching $PWD/warp/_srsc/build_dll.py to use dynamic libraries"
       substituteInPlace "$PWD/warp/_src/build_dll.py" \
         --replace-fail '-lcudart_static' '-lcudart' \
         --replace-fail '-lnvrtc_static' '-lnvrtc' \
         --replace-fail '-lnvrtc-builtins_static' '-lnvrtc-builtins' \
-        --replace-fail '-lnvJitLink_static' '-lnvJitLink' \
-        --replace-fail '-lmathdx_static' '-lmathdx'
+        --replace-fail '-lnvJitLink_static' '-lnvJitLink'
     ''
   )
   # These tests fail on CPU and CUDA.
@@ -197,6 +175,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
       cudaPackages.cuda_nvcc
       cudaPackages.cuda_nvrtc
     ]
+    # Recent CUDA releases (e.g. 13.4) no longer ship nvPTXCompiler.h within cuda_nvcc
+    ++ lib.optionals (cudaSupport && cudaPackages ? libnvptxcompiler) [
+      cudaPackages.libnvptxcompiler
+    ]
     ++ lib.optionals libmathdxSupport [
       libmathdx
       cudaPackages.libcublas
@@ -215,6 +197,14 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
           (lib.getLib llvmPackages.libclang)
         ];
       };
+      # Warp expects both include/ and lib/libmathdx_static.a under --libmathdx-path
+      libmathdxPath = symlinkJoin {
+        name = "libmathdx-path";
+        paths = [
+          libmathdx
+          libmathdx.static
+        ];
+      };
       buildOptions =
         lib.optionals standaloneSupport [
           "--standalone"
@@ -232,7 +222,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         ]
         ++ lib.optionals libmathdxSupport [
           "--use-libmathdx"
-          "--libmathdx-path=${libmathdx}"
+          "--libmathdx-path=${libmathdxPath}"
         ]
         ++ lib.optionals (!libmathdxSupport) [
           "--no-use-libmathdx"
@@ -263,6 +253,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         python' = python.withPackages (_: [
           warp-lang
           jax
+          pillow
           torch
         ]);
         # Disable paddlepaddle interop tests: malloc(): unaligned tcache chunk detected
diff --git a/pkgs/development/python-modules/warp-lang/libmathdx.nix b/pkgs/development/python-modules/warp-lang/libmathdx.nix
index ff3f06c2c7dc..1a44ce52c732 100644
--- a/pkgs/development/python-modules/warp-lang/libmathdx.nix
+++ b/pkgs/development/python-modules/warp-lang/libmathdx.nix
@@ -6,11 +6,34 @@
   stdenvNoCC,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
-  # NOTE: The version used should match the version Warp requires:
+let
+  cudaMajorVersion = cudaPackages.cudaMajorVersion; # only 12, 13 supported
+
+  # NOTE: The versions used should match the versions Warp requires:
   # https://github.com/NVIDIA/warp/blob/${version}/deps/libmathdx-deps.packman.xml
+  # NVIDIA no longer publishes new libmathdx releases for CUDA 12.
+  # nix-hash --type sha256 --to-sri $(nix-prefetch-url "https://...")
+  releases = {
+    "12" = {
+      version = "0.3.1";
+      hashes = {
+        aarch64-linux = "sha256-hm7VbDNncnPxCmUoW3RglUHPiTdFWOJDSsn7XUyd47o=";
+        x86_64-linux = "sha256-soL5XwAos5iA5+dxVezQFXAJBShq/Yi9YxByiUCQ+dk=";
+      };
+    };
+    "13" = {
+      version = "0.4.1";
+      hashes = {
+        aarch64-linux = "sha256-JpLDb4AgQX4TYWVIirfF25Q8pKN48ftgQNY0LgfTjVw=";
+        x86_64-linux = "sha256-fOCytY3TT0LS2mMcFNl/YzvpcoenSMq1ewVdYRgjB00=";
+      };
+    };
+  };
+  release = releases.${cudaMajorVersion} or null;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libmathdx";
-  version = "0.2.3";
+  version = release.version or "unsupported";
 
   outputs = [
     "out"
@@ -20,8 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src =
     let
       baseURL = "https://developer.nvidia.com/downloads/compute/cublasdx/redist/cublasdx";
-      cudaMajorVersion = cudaPackages.cudaMajorVersion; # only 12, 13 supported
-      cudaVersion = "${cudaMajorVersion}.0"; # URL example: ${baseURL}/cuda12/${name}-${version}-cuda12.0.zip
+      cudaVersion = "${cudaMajorVersion}.0"; # URL example: ${baseURL}/cuda12/${name}-${version}-cuda12.0.tar.gz
       name = lib.concatStringsSep "-" [
         finalAttrs.pname
         "Linux"
@@ -29,18 +51,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         finalAttrs.version
         "cuda${cudaVersion}"
       ];
-
-      # nix-hash --type sha256 --to-sri $(nix-prefetch-url "https://...")
-      hashes = {
-        "12" = {
-          aarch64-linux = "sha256-d/aBC+zU2ciaw3isv33iuviXYaLGLdVDdzynGk9SFck=";
-          x86_64-linux = "sha256-CHIH0s4SnA67COtHBkwVCajW/3f0VxNBmuDLXy4LFIg=";
-        };
-        "13" = {
-          aarch64-linux = "sha256-TetJbMts8tpmj5PV4+jpnUHMcooDrXUEKL3aGWqilKI=";
-          x86_64-linux = "sha256-wLJLbRpQWa6QEm8ibm1gxt3mXvkWvu0vEzpnqTIvE1M=";
-        };
-      };
     in
     lib.mapNullable (
       hash:
@@ -48,23 +58,32 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         inherit hash name;
         url = "${baseURL}/cuda${cudaMajorVersion}/${name}.tar.gz";
       }
-    ) (hashes.${cudaMajorVersion}.${stdenvNoCC.hostPlatform.system} or null);
+    ) (release.hashes.${stdenvNoCC.hostPlatform.system} or null);
 
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    let
+      extraTarFlags = toString (
+        # Starting with 0.4.0, the archive wraps its content in a top-level `libmathdx-linux-<arch>` directory
+        lib.optionals (lib.versionAtLeast finalAttrs.version "0.4.0") [
+          "--strip-components=1"
+        ]
+      );
+    in
+    ''
+      runHook preInstall
 
-    mkdir -p "$out"
-    tar -xzf "$src" -C "$out"
+      mkdir -p "$out"
+      tar -xzf "$src" -C "$out" ${extraTarFlags}
 
-    mkdir -p "$static"
-    moveToOutput "lib/libmathdx_static.a" "$static"
+      mkdir -p "$static"
+      moveToOutput "lib/libmathdx_static.a" "$static"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   meta = {
     description = "Library used to integrate cuBLASDx and cuFFTDx into Warp";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..87f3e75d3852 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22484,12 +22484,9 @@ self: super: with self; {
   warlock = callPackage ../development/python-modules/warlock { };
 
   warp-lang = callPackage ../development/python-modules/warp-lang {
-    # warp targets LLVM 21 in its build-from-source path (build_llvm.py clones llvmorg-21.x) and
-    # guards native/clang/clang.cpp for LLVM up to 22, so it builds against nixpkgs' from-source
-    # LLVM 21. One getHostCPUFeatures() call is missing its version guard upstream; the derivation
-    # patches that. See the postPatch in warp-lang/default.nix.
-    stdenv = if stdenv.hostPlatform.isDarwin then pkgs.llvmPackages_21.stdenv else pkgs.stdenv;
-    llvmPackages = pkgs.llvmPackages_21;
+    # warp targets LLVM 22 in its build-from-source path (build_llvm.py clones llvmorg-22.x)
+    stdenv = if stdenv.hostPlatform.isDarwin then pkgs.llvmPackages_22.stdenv else pkgs.stdenv;
+    llvmPackages = pkgs.llvmPackages_22;
   };
 
   warp-nn = callPackage ../development/python-modules/warp-nn { };
