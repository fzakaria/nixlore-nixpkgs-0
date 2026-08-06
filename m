From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libclc: drop
Date: Thu, 06 Aug 2026 06:02:33 +0000
Message-ID: <549754.patch.935c23a7e97f@nixpkgs.nixlore.dev>
In-Reply-To: <549754@nixpkgs.nixlore.dev>
References: <549754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549754/commits/935c23a7e97fbbb8b80a70eaf8e31ceeef7ba365
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing but Mesa uses it, and Mesa uses mesa-libclc now,
so simplify the LLVM builds by deleting this.
---
 .../llvm/18/libclc/gnu-install-dirs.patch     |  10 --
 .../llvm/19/libclc/use-default-paths.patch    |  31 -----
 .../llvm/20/libclc/use-default-paths.patch    |  22 ----
 .../llvm/21/libclc/gnu-install-dirs.patch     |   8 --
 .../compilers/llvm/common/default.nix         |   2 -
 .../compilers/llvm/common/libclc/default.nix  | 111 ------------------
 .../compilers/llvm/common/patches.nix         |  25 ----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 9 files changed, 1 insertion(+), 210 deletions(-)
 delete mode 100644 pkgs/development/compilers/llvm/18/libclc/gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/llvm/19/libclc/use-default-paths.patch
 delete mode 100644 pkgs/development/compilers/llvm/20/libclc/use-default-paths.patch
 delete mode 100644 pkgs/development/compilers/llvm/21/libclc/gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/llvm/common/libclc/default.nix

diff --git a/pkgs/development/compilers/llvm/18/libclc/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/libclc/gnu-install-dirs.patch
deleted file mode 100644
index 1e5108a27c38..000000000000
--- a/pkgs/development/compilers/llvm/18/libclc/gnu-install-dirs.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/libclc.pc.in
-+++ b/libclc.pc.in
-@@ -1,5 +1,5 @@
--includedir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@
--libexecdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_DATADIR@/clc
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
-+libexecdir=@CMAKE_INSTALL_FULL_DATADIR@/clc
- 
- Name: libclc
- Description: Library requirements of the OpenCL C programming language
diff --git a/pkgs/development/compilers/llvm/19/libclc/use-default-paths.patch b/pkgs/development/compilers/llvm/19/libclc/use-default-paths.patch
deleted file mode 100644
index 09079242eeac..000000000000
--- a/pkgs/development/compilers/llvm/19/libclc/use-default-paths.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From e8b910246d0c7c3d9fff994f71c6f8a48ec09a50 Mon Sep 17 00:00:00 2001
-From: Tristan Ross <tristan.ross@midstall.com>
-Date: Sat, 24 Aug 2024 19:56:24 -0700
-Subject: [PATCH] [libclc] use default paths with find_program when possible
-
----
- libclc/CMakeLists.txt | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 02bb859ae8590b..6bcd8ae52a5794 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -55,7 +55,7 @@ if( LIBCLC_STANDALONE_BUILD OR CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DI
-   # Import required tools
-   if( NOT EXISTS ${LIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR} )
-     foreach( tool IN ITEMS clang llvm-as llvm-link opt )
--      find_program( LLVM_TOOL_${tool} ${tool} PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )
-+      find_program( LLVM_TOOL_${tool} ${tool} PATHS ${LLVM_TOOLS_BINARY_DIR} )
-       set( ${tool}_exe ${LLVM_TOOL_${tool}} )
-       set( ${tool}_target )
-     endforeach()
-@@ -104,7 +104,7 @@ foreach( tool IN ITEMS clang opt llvm-as llvm-link )
- endforeach()
- 
- # llvm-spirv is an optional dependency, used to build spirv-* targets.
--find_program( LLVM_SPIRV llvm-spirv PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )
-+find_program( LLVM_SPIRV llvm-spirv PATHS ${LLVM_TOOLS_BINARY_DIR} )
- 
- if( LLVM_SPIRV )
-   add_executable( libclc::llvm-spirv IMPORTED GLOBAL )
diff --git a/pkgs/development/compilers/llvm/20/libclc/use-default-paths.patch b/pkgs/development/compilers/llvm/20/libclc/use-default-paths.patch
deleted file mode 100644
index 364d503dbdc7..000000000000
--- a/pkgs/development/compilers/llvm/20/libclc/use-default-paths.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index b0e7aac6f8f3..af17e62588fe 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -57,7 +57,7 @@ if( LIBCLC_STANDALONE_BUILD OR CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DI
-   # Import required tools
-   if( NOT EXISTS ${LIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR} )
-     foreach( tool IN ITEMS clang llvm-as llvm-link opt )
--      find_program( LLVM_TOOL_${tool} ${tool} PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )
-+    find_program( LLVM_TOOL_${tool} ${tool} PATHS ${LLVM_TOOLS_BINARY_DIR} )
-       set( ${tool}_exe ${LLVM_TOOL_${tool}} )
-       set( ${tool}_target )
-     endforeach()
-@@ -93,7 +93,7 @@ if( EXISTS ${LIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR} )
-   # and custom tools.
-   foreach( tool IN ITEMS clang llvm-as llvm-link opt )
-     find_program( LLVM_CUSTOM_TOOL_${tool} ${tool}
--      PATHS ${LIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )
-+      PATHS ${LIBCLC_CUSTOM_LLVM_TOOLS_BINARY_DIR} )
-     set( ${tool}_exe ${LLVM_CUSTOM_TOOL_${tool}} )
-     set( ${tool}_target )
-   endforeach()
diff --git a/pkgs/development/compilers/llvm/21/libclc/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/21/libclc/gnu-install-dirs.patch
deleted file mode 100644
index 637e33d981ef..000000000000
--- a/pkgs/development/compilers/llvm/21/libclc/gnu-install-dirs.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/libclc.pc.in
-+++ b/libclc.pc.in
-@@ -1,4 +1,4 @@
--libexecdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_DATADIR@/clc
-+libexecdir=@CMAKE_INSTALL_FULL_DATADIR@/clc
- 
- Name: libclc
- Description: Library requirements of the OpenCL C programming language
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 4907eb786839..af2e39dced09 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -467,8 +467,6 @@ makeScopeWithSplicing' {
       openmp = callPackage ./openmp { };
 
       mlir = callPackage ./mlir { };
-
-      libclc = callPackage ./libclc { };
     }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "19") {
       bolt = callPackage ./bolt { };
diff --git a/pkgs/development/compilers/llvm/common/libclc/default.nix b/pkgs/development/compilers/llvm/common/libclc/default.nix
deleted file mode 100644
index 69350a9d3834..000000000000
--- a/pkgs/development/compilers/llvm/common/libclc/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  version,
-  runCommand,
-  monorepoSrc,
-  llvm,
-  buildPackages,
-  buildLlvmPackages,
-  ninja,
-  cmake,
-  python3,
-  release_version,
-  getVersionFile,
-}:
-let
-  spirv-llvm-translator = buildPackages.spirv-llvm-translator.override {
-    inherit (buildLlvmPackages) llvm;
-  };
-
-  # The build requires an unwrapped clang but wrapped clang++ thus we need to
-  # split the unwrapped clang out to prevent the build from finding the
-  # unwrapped clang++
-  clang-only = runCommand "clang-only" { } ''
-    mkdir -p "$out"/bin
-    ln -s "${lib.getExe' buildLlvmPackages.clang.cc "clang"}" "$out"/bin
-  '';
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libclc";
-  inherit version;
-
-  src = runCommand "libclc-src-${version}" { inherit (monorepoSrc) passthru; } ''
-    mkdir -p "$out"
-    cp -r ${monorepoSrc}/cmake "$out"
-    cp -r ${monorepoSrc}/libclc "$out"
-  '';
-
-  sourceRoot = "${finalAttrs.src.name}/libclc";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  patches = [
-    (getVersionFile "libclc/gnu-install-dirs.patch")
-  ]
-  # LLVM 19 changes how host tools are looked up.
-  # Need to remove NO_DEFAULT_PATH and the PATHS arguments for find_program
-  # so CMake can actually find the tools in nativeBuildInputs.
-  # https://github.com/llvm/llvm-project/pull/105969
-  ++ lib.optional (lib.versionAtLeast release_version "19") (
-    getVersionFile "libclc/use-default-paths.patch"
-  );
-
-  # cmake expects all required binaries to be in the same place, so it will not be able to find clang without the patch
-  postPatch =
-    lib.optionalString (lib.versionOlder release_version "19") ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'find_program( LLVM_CLANG clang PATHS ''${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )' \
-                  'find_program( LLVM_CLANG clang PATHS "${buildLlvmPackages.clang.cc}/bin" NO_DEFAULT_PATH )' \
-        --replace-fail 'find_program( LLVM_AS llvm-as PATHS ''${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )' \
-                  'find_program( LLVM_AS llvm-as PATHS "${buildLlvmPackages.llvm}/bin" NO_DEFAULT_PATH )' \
-        --replace-fail 'find_program( LLVM_LINK llvm-link PATHS ''${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )' \
-                  'find_program( LLVM_LINK llvm-link PATHS "${buildLlvmPackages.llvm}/bin" NO_DEFAULT_PATH )' \
-        --replace-fail 'find_program( LLVM_OPT opt PATHS ''${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )' \
-                  'find_program( LLVM_OPT opt PATHS "${buildLlvmPackages.llvm}/bin" NO_DEFAULT_PATH )' \
-        --replace-fail 'find_program( LLVM_SPIRV llvm-spirv PATHS ''${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH )' \
-                  'find_program( LLVM_SPIRV llvm-spirv PATHS "${spirv-llvm-translator}/bin" NO_DEFAULT_PATH )'
-    ''
-    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
-      if (lib.versionOlder release_version "19") then
-        ''
-          substituteInPlace CMakeLists.txt \
-            --replace-fail 'COMMAND prepare_builtins' \
-                           'COMMAND ${buildLlvmPackages.libclc.dev}/bin/prepare_builtins'
-        ''
-      else
-        ''
-          substituteInPlace CMakeLists.txt \
-            --replace-fail 'set( prepare_builtins_exe prepare_builtins )' \
-                           'set( prepare_builtins_exe ${buildLlvmPackages.libclc.dev}/bin/prepare_builtins )'
-        ''
-    );
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    python3
-  ]
-  ++ lib.optionals (lib.versionAtLeast release_version "19") [
-    clang-only
-    llvm
-    spirv-llvm-translator
-  ];
-  buildInputs = [ llvm ];
-  strictDeps = true;
-
-  postInstall = lib.optionalString (lib.versionOlder finalAttrs.version "22.1") ''
-    install -Dt $dev/bin prepare_builtins
-  '';
-
-  meta = {
-    homepage = "http://libclc.llvm.org/";
-    description = "Implementation of the library requirements of the OpenCL C programming language";
-    mainProgram = "prepare_builtins";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 2b6ba46d02cf..b700709c18ab 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -106,31 +106,6 @@
       path = ../18;
     }
   ];
-  "libclc/use-default-paths.patch" = [
-    {
-      after = "20";
-      path = ../20;
-    }
-    {
-      after = "19";
-      before = "20";
-      path = ../19;
-    }
-    {
-      after = "20";
-      path = ../20;
-    }
-  ];
-  "libclc/gnu-install-dirs.patch" = [
-    {
-      before = "21";
-      path = ../18;
-    }
-    {
-      after = "21";
-      path = ../21;
-    }
-  ];
   "mlir/mlir-add-include-cstdint.patch" = [
     {
       after = "18";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a0d1933bab89..dac28e0f1f6a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1250,6 +1250,7 @@ mapAliases {
   libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
   libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
   libchamplain = throw "'libchamplain' has been removed due to reliance on insecure libsoup 2.4. Consider using 'libchamplain_libsoup3' instead"; # Added 2026-05-29
+  libclc = throw "'libclc' has been removed, as no packages use it; reach out to LLVM/Mesa maintainers if you need this back."; # Added 2026-08-06
   libdbiDrivers = warnAlias "'libdbiDrivers' has been renamed to 'libdbi-drivers'" libdbi-drivers; # Added 2026-02-08
   libdbiDriversBase = warnAlias "'libdbiDriversBase' has been renamed to 'libdbi-drivers-base'" libdbi-drivers-base; # Added 2026-02-08
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 805442134f6b..eae5bedf584c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3908,7 +3908,6 @@ with pkgs;
   llvm = llvmPackages.llvm;
   flang = llvmPackages_20.flang;
 
-  libclc = llvmPackages.libclc;
   libllvm = llvmPackages.libllvm;
   llvm-manpages = llvmPackages.llvm-manpages;
 
