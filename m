From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.40.04 -> 6.42.00
Date: Fri, 06 Nov 2026 14:40:47 +0000
Message-ID: <584038.patch.5f140ec899fb@nixpkgs.nixlore.dev>
In-Reply-To: <584038@nixpkgs.nixlore.dev>
References: <584038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584038/commits/5f140ec899fb68508237038df26c621d9d97806f
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes required by the new release series:

* ROOT 6.42 is based on LLVM 22. Update clang-root to the corresponding
  tag of the ROOT fork of LLVM, and dropping the LLVM_LINK_LLVM_DYLIB
  patch thanks to https://github.com/root-project/root/commit/4de3462b8ded3b2d7ad2aae7ecff292002e2f095.

* JSROOT, openui5, and mathjax are no longer bundled in the ROOT
  sources. Like Clad, they are downloaded as an archive at build time.

* As of https://github.com/root-project/root/commit/c34962099b338423f1e1f39809d61cdd332c476a,
  the Darwin std modulemap is generated from the libc++ of the compiler
  instead of the one in the SDK now, which was the reason for disabling
  runtime_cxxmodules on Darwin. Drop that workaround.

Cleanups that are made possible by the update or were overdue:

* Drop the preConfigure workarounds. ROOT only uses the bundled
  third-party sources when the corresponding builtin_* option is enabled
  explicitly, and a missing system package is a configure error, so
  removing them did not protect against anything anymore. The
  compiledata.sh shebang and the lcgpackages substitution are not needed
  anymore either, thanks to https://github.com/root-project/root/commit/1b6d33beb8261075bf9b8cd78b0a022e029e12e4.

* Drop the MACOSX_DEPLOYMENT_TARGET override. It was added for ROOT
  6.26, whose bundled clang 9 rejected macOS deployment targets with a
  major version other than 10.

* Remove the -Dsqlite=OFF and -Dfitsio=OFF flags that date back to the
  first Darwin build in 2016, so that the defaults of ROOT apply, and add
  the corresponding dependencies. Use civetweb from nixpkgs.

* Fix the license (ROOT is LGPL 2.1 or later), add mainProgram and
  changelog, and drop the unused writeText input.

* For clang-root, fetch the tarball from GitHub instead of cloning,
  remove the duplicated C_INCLUDE_DIRS flag and the unneeded git and
  pkg-config inputs, move python3 to nativeBuildInputs, add meta, and
  use finalAttrs.

* Link the Python package from passthru.tests and add ROOT.RDF to its
  import checks.
---
 ...LVM-overwriting-LLVM_LINK_LLVM_DYLIB.patch |  55 ---------
 pkgs/by-name/ro/root/clang-root.nix           |  51 ++++----
 pkgs/by-name/ro/root/package.nix              | 116 +++++++++++-------
 .../python-modules/root/default.nix           |   1 +
 4 files changed, 104 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/by-name/ro/root/Fix-find_package-LLVM-overwriting-LLVM_LINK_LLVM_DYLIB.patch

diff --git a/pkgs/by-name/ro/root/Fix-find_package-LLVM-overwriting-LLVM_LINK_LLVM_DYLIB.patch b/pkgs/by-name/ro/root/Fix-find_package-LLVM-overwriting-LLVM_LINK_LLVM_DYLIB.patch
deleted file mode 100644
index 86197023f678..000000000000
--- a/pkgs/by-name/ro/root/Fix-find_package-LLVM-overwriting-LLVM_LINK_LLVM_DYLIB.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From a4ed1625ee4e74c4e8664742165d6a485b737d57 Mon Sep 17 00:00:00 2001
-From: Jonas Rembser <jonas.rembser@cern.ch>
-Date: Tue, 22 Apr 2025 12:36:46 +0200
-Subject: [PATCH] Work around find_package(LLVM) overwriting
- LLVM_LINK_LLVM_DYLIB
-
----
- clang/CMakeLists.txt          | 10 ++++++++++
- .../clang/cmake/modules/ClangConfig.cmake.in           |  6 ++++++
- 2 files changed, 16 insertions(+)
-
-diff --git a/clang/CMakeLists.txt b/clang/CMakeLists.txt
-index 5f2b7f064d..a9581d081e 100644
---- a/clang/CMakeLists.txt
-+++ b/clang/CMakeLists.txt
-@@ -28,7 +28,17 @@ if(CLANG_BUILT_STANDALONE)
-     mark_as_advanced(LLVM_ENABLE_ASSERTIONS)
-   endif()
- 
-+  # Remember current value of LLVM_LINK_LLVM_DYLIB and reset later, because
-+  # find_package(LLVM) is overwriting it without a good reason. See:
-+  # https://github.com/llvm/llvm-project/pull/135570
-+  if(DEFINED LLVM_LINK_LLVM_DYLIB)
-+    set(llvm_link_llvm_dylib ${LLVM_LINK_LLVM_DYLIB})
-+  endif()
-   find_package(LLVM REQUIRED HINTS "${LLVM_CMAKE_DIR}")
-+  if(DEFINED llvm_link_llvm_dylib)
-+    set(LLVM_LINK_LLVM_DYLIB ${llvm_link_llvm_dylib})
-+  endif()
-+
-   list(APPEND CMAKE_MODULE_PATH "${LLVM_DIR}")
- 
-   # Turn into CACHE PATHs for overwritting
-diff --git a/clang/cmake/modules/ClangConfig.cmake.in b/clang/cmake/modules/ClangConfig.cmake.in
-index 5f67681649..36a34ddab2 100644
---- a/clang/cmake/modules/ClangConfig.cmake.in
-+++ b/clang/cmake/modules/ClangConfig.cmake.in
-@@ -3,8 +3,14 @@
- @CLANG_CONFIG_CODE@
- 
- set(LLVM_VERSION @LLVM_VERSION_MAJOR@.@LLVM_VERSION_MINOR@.@LLVM_VERSION_PATCH@)
-+
-+# ROOT calls find_package(LLVM) before find_package(Clang), and
-+# find_package(LLVM) is overwriting LLVM_LINK_LLVM_DYLIB without a good
-+# reason. See: https://github.com/llvm/llvm-project/pull/135570
-+# So we need to set it to what it needs to be for ROOT.
- find_package(LLVM ${LLVM_VERSION} EXACT REQUIRED CONFIG
-              HINTS "@CLANG_CONFIG_LLVM_CMAKE_DIR@")
-+set(LLVM_LINK_LLVM_DYLIB OFF)
- 
- set(CLANG_EXPORTED_TARGETS "@CLANG_EXPORTS@")
- set(CLANG_CMAKE_DIR "@CLANG_CONFIG_CMAKE_DIR@")
--- 
-2.49.0
-
diff --git a/pkgs/by-name/ro/root/clang-root.nix b/pkgs/by-name/ro/root/clang-root.nix
index c44377c661e2..d0fa2657865a 100644
--- a/pkgs/by-name/ro/root/clang-root.nix
+++ b/pkgs/by-name/ro/root/clang-root.nix
@@ -1,37 +1,30 @@
 {
   stdenv,
   lib,
-  fetchgit,
+  fetchFromGitHub,
   apple-sdk,
   cmake,
-  git,
-  llvm_20,
-  pkg-config,
+  llvm_22,
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clang-root";
-  version = "20-20260616-01";
+  version = "22-20261028-01";
 
-  src = fetchgit {
-    url = "https://github.com/root-project/llvm-project";
-    tag = "ROOT-llvm${version}";
-    hash = "sha256-WRgM1vuK2vQ5CC/QkKnLtq6d61rfo1bCV9fIxPYWKiU=";
+  src = fetchFromGitHub {
+    owner = "root-project";
+    repo = "llvm-project";
+    tag = "ROOT-llvm${finalAttrs.version}";
+    hash = "sha256-Zp/I/sT0cfW2N/VobE5yX5XCDUnP/s5hjn4W7QFR+AM=";
   };
 
   nativeBuildInputs = [
     cmake
-    pkg-config
-    git
-  ];
-  buildInputs = [
-    llvm_20
     python3
   ];
-
-  patches = [
-    ./Fix-find_package-LLVM-overwriting-LLVM_LINK_LLVM_DYLIB.patch
+  buildInputs = [
+    llvm_22
   ];
 
   preConfigure = ''
@@ -43,10 +36,9 @@ stdenv.mkDerivation rec {
     "-DCLANG_ENABLE_ARCMT=OFF"
     "-DCLANG_ENABLE_STATIC_ANALYZER=OFF"
     "-DCLANG_LINK_CLANG_DYLIB=OFF"
-    "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
     "-DLLVM_INCLUDE_TESTS=OFF"
     "-DLLVM_LINK_LLVM_DYLIB=OFF"
-    "-DLLVM_MAIN_SRC_DIR=${llvm_20.src}"
+    "-DLLVM_MAIN_SRC_DIR=${llvm_22.src}"
   ]
   ++ (
     if stdenv.hostPlatform.isDarwin then
@@ -54,4 +46,21 @@ stdenv.mkDerivation rec {
     else
       lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
   );
-}
+
+  meta = {
+    description = "Clang with the patches required by ROOT's C++ interpreter";
+    homepage = "https://github.com/root-project/llvm-project";
+    # Same as for the LLVM packages in nixpkgs
+    license =
+      with lib.licenses;
+      AND [
+        ncsa
+        (WITH asl20 llvm-exception)
+      ];
+    platforms = lib.platforms.unix;
+    maintainers = [
+      lib.maintainers.guitargeek
+      lib.maintainers.veprbl
+    ];
+  };
+})
diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index 98b2b598bf8d..ffb111267fe9 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -3,15 +3,15 @@
   lib,
   blas,
   callPackage,
+  cfitsio,
+  civetweb,
   curl,
-  fetchFromGitHub,
   fetchurl,
+  linkFarm,
   makeWrapper,
-  writeText,
   apple-sdk,
   cmake,
   coreutils,
-  git,
   davix,
   fftw,
   ftgl,
@@ -23,7 +23,7 @@
   libGL,
   libxcrypt,
   libxml2,
-  llvm_20,
+  llvm_22,
   lsof,
   lz4,
   libxpm,
@@ -38,11 +38,13 @@
   pkg-config,
   procps,
   python3,
+  sqlite,
   which,
   xxhash,
   zlib,
   zstd,
   giflib,
+  git,
   libjpeg,
   libtiff,
   libpng,
@@ -56,25 +58,65 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "root";
-  version = "6.40.04";
+  version = "6.42.00";
 
   passthru = {
-    tests = import ./tests { inherit callPackage; };
+    tests = import ./tests { inherit callPackage; } // {
+      # The Python package runs the import checks for the PyROOT bindings
+      pyroot = python3.pkgs.root;
+    };
   };
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
-    hash = "sha256-RK2iU7GTXTS2gBIiIy1Qcx/nxePLz6tHc0yFAxz75NM=";
+    hash = "sha256-lkmtFtV3O9BRmetePMoVgIR6MMlZ4+aMNxe0ccFUxLI=";
   };
 
-  clad_src = fetchFromGitHub {
-    owner = "vgvassilev";
-    repo = "clad";
-    # Make sure that this is the same tag as in the ROOT build files!
-    # https://github.com/root-project/root/blob/master/interpreter/cling/tools/plugins/clad/CMakeLists.txt#L76
-    tag = "v2.3";
-    hash = "sha256-gEJlQ2Vg9EUX1tslI4HaUnusvdSomsYHiE8mZMygEOw=";
-  };
+  # Hashes are checked at ROOT build time, so wrong downloads will not be silently accepted
+  builtin_downloads = linkFarm "root-builtin-downloads" [
+    {
+      name = "jsroot-7.12.0.tar.gz";
+      path = fetchurl {
+        url = "https://github.com/root-project/jsroot/releases/download/7.12.0/JsRoot7120.tar.gz";
+        hash = "sha256-5dgoiHUL2nAJCsS/81VzQAA3LJg6Pv8R1n76CfMNSwY=";
+      };
+    }
+    {
+      name = "openui5-runtime-1.152.0.zip";
+      path = fetchurl {
+        url = "https://github.com/UI5/openui5/releases/download/1.152.0/openui5-runtime-1.152.0.zip";
+        hash = "sha256-SIICPUdg7UwgYC423Rg7AqU4/H6Lv9pge24lvRy7zbE=";
+      };
+    }
+    {
+      name = "mathjax-3.2.0.tar.gz";
+      path = fetchurl {
+        url = "https://github.com/mathjax/MathJax/archive/refs/tags/3.2.0.tar.gz";
+        hash = "sha256-aEfxz92YCvvjG0ZkdNowGlarhZpn2ANUQrBS3UrC+gM=";
+      };
+    }
+    {
+      name = "clad-2.5.tar.gz";
+      path = fetchurl {
+        url = "https://github.com/vgvassilev/clad/archive/refs/tags/v2.5.tar.gz";
+        hash = "sha256-9Uig5Opphah/x7h484eR80+W7x3AakH/NdcFjXWvFBc=";
+      };
+    }
+    {
+      name = "RenderCore-2.3.2.tar.gz";
+      path = fetchurl {
+        url = "https://github.com/UL-FRI-LGM/RenderCore/releases/download/2.3.2/RenderCore-2.3.2.tar.gz";
+        hash = "sha256-qfeGuqSbkj9F0JxYnKLjHZJ3kBlpaNfr0dT9qG5jxNg=";
+      };
+    }
+    {
+      name = "RenderCore-assets-1.0.tar.gz";
+      path = fetchurl {
+        url = "https://github.com/UL-FRI-LGM/RenderCore/releases/download/assets-1.0/RenderCore-assets-1.0.tar.gz";
+        hash = "sha256-GKmP6gZz7VVVLDVsSMcKX8r295LjNLWVaEJ0eO4VEmA=";
+      };
+    }
+  ];
 
   # ROOT requires a patched version of clang
   clang = (callPackage ./clang-root.nix { });
@@ -91,6 +133,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     finalAttrs.clang
     blas
+    cfitsio
+    (civetweb.override {
+      # ROOT requires civetweb with websocket, zlib and unix domain socket support
+      withWebSockets = true;
+      withZlib = true;
+      withUnixSockets = true;
+    })
     curl
     davix
     fftw
@@ -103,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     libxcrypt
     libxml2
-    llvm_20
+    llvm_22
     lz4
     openssl
     patchRcPathCsh
@@ -111,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchRcPathPosix
     pcre2
     python3
+    sqlite
     onetbb
     xrootd
     xxhash
@@ -131,40 +181,18 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
   ];
 
-  preConfigure = ''
-    for path in builtins/*; do
-      if [[ "$path" != "builtins/openui5" ]] && [[ "$path" != "builtins/rendercore" ]]; then
-        rm -rf "$path"
-      fi
-    done
-    substituteInPlace cmake/modules/SearchInstalledSoftware.cmake \
-      --replace-fail 'set(lcgpackages ' '#set(lcgpackages '
-
-    patchShebangs cmake/unix/
-  ''
-  +
-    lib.optionalString
-      (stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11")
-      ''
-        MACOSX_DEPLOYMENT_TARGET=10.16
-      '';
-
   cmakeFlags = [
-    "-DCLAD_SOURCE_DIR=${finalAttrs.clad_src}"
     "-DClang_DIR=${finalAttrs.clang}/lib/cmake/clang"
     "-Dbuiltin_clang=OFF"
     "-Dbuiltin_llvm=OFF"
+    "-Dbuiltin_jsroot=ON"
+    "-Dbuiltin_mathjax=ON"
+    "-Dbuiltin_openui5=ON"
+    "-DROOT_DOWNLOAD_DIR=${finalAttrs.builtin_downloads}"
     "-Dfail-on-missing=ON"
     "-Dfftw3=ON"
-    "-Dfitsio=OFF"
     "-Dmathmore=ON"
-    "-Dsqlite=OFF"
     "-Dvdt=OFF"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # fatal error: module map file '/nix/store/<hash>-Libsystem-osx-10.12.6/include/module.modulemap' not found
-    # fatal error: could not build module '_Builtin_intrinsics'
-    "-Druntime_cxxmodules=OFF"
   ];
 
   postInstall = ''
@@ -233,11 +261,13 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://root.cern/";
     description = "Data analysis framework";
+    changelog = "https://root.cern/doc/v${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}/release-notes.html";
     platforms = lib.platforms.unix;
     maintainers = [
       lib.maintainers.guitargeek
       lib.maintainers.veprbl
     ];
-    license = lib.licenses.lgpl21;
+    license = lib.licenses.lgpl21Plus;
+    mainProgram = "root";
   };
 })
diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
index 4a8c7e487342..fc32a872ca66 100644
--- a/pkgs/development/python-modules/root/default.nix
+++ b/pkgs/development/python-modules/root/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage {
     "ROOT"
     "ROOT.Experimental"
     "ROOT.Math"
+    "ROOT.RDF"
     "ROOT.RooFit"
     "ROOT.std"
   ];
