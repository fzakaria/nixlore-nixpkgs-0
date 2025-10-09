From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shader-slang: remove broken LLVM support
Date: Thu, 09 Oct 2025 14:05:05 +0000
Message-ID: <450298.patch.f5be9970ba20@nixpkgs.nixlore.dev>
In-Reply-To: <450298@nixpkgs.nixlore.dev>
References: <450298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450298/commits/f5be9970ba2031763c189bf267b62c139b946c5b
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slang only supports old LLVM versions that we have already dropped in
nixpkgs.
Furthermore, the LLVM support was in a semi broken state before that, as
it was unclear how it would actually be used by end users.
---
 .../sh/shader-slang/1-shared-llvm.patch       | 27 -------------------
 pkgs/by-name/sh/shader-slang/package.nix      | 22 +--------------
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shader-slang/1-shared-llvm.patch

diff --git a/pkgs/by-name/sh/shader-slang/1-shared-llvm.patch b/pkgs/by-name/sh/shader-slang/1-shared-llvm.patch
deleted file mode 100644
index 587724e64872..000000000000
--- a/pkgs/by-name/sh/shader-slang/1-shared-llvm.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/cmake/LLVM.cmake b/cmake/LLVM.cmake
-index 3c7c1b54..7f66d6bd 100644
---- a/cmake/LLVM.cmake
-+++ b/cmake/LLVM.cmake
-@@ -7,7 +7,7 @@ function(llvm_target_from_components target_name)
-         ${components}
-     )
-     add_library(${target_name} INTERFACE)
--    target_link_libraries(${target_name} INTERFACE ${llvm_libs})
-+    target_link_libraries(${target_name} INTERFACE LLVM)
-     target_include_directories(
-         ${target_name}
-         SYSTEM
-@@ -66,12 +66,7 @@ function(fetch_or_build_slang_llvm)
-         llvm_target_from_components(llvm-dep filecheck native orcjit)
-         clang_target_from_libs(
-             clang-dep
--            clangBasic
--            clangCodeGen
--            clangDriver
--            clangLex
--            clangFrontend
--            clangFrontendTool
-+            clang-cpp
-         )
-         slang_add_target(
-             source/slang-llvm
diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 187be22c7b6d..f66135fef376 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -11,19 +11,11 @@
   libX11,
   glslang,
   unordered_dense,
-  llvmPackages,
   versionCheckHook,
   gitUpdater,
 
   # Required for compiling to SPIR-V or GLSL
   withGlslang ? true,
-  # Can be used for compiling shaders to CPU targets, see:
-  # https://github.com/shader-slang/slang/blob/master/docs/cpu-target.md
-  # If `withLLVM` is disabled, Slang will fall back to the C++ compiler found
-  # in the environment, if one exists.
-  withLLVM ? false,
-  # Dynamically link against libllvm and libclang++ (upstream defaults to static)
-  withSharedLLVM ? withLLVM,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,11 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  patches = lib.optionals withSharedLLVM [
-    # Upstream statically links libllvm and libclang++, resulting in a ~5x increase in binary size.
-    ./1-shared-llvm.patch
-  ];
-
   postPatch = ''
     # Header location has moved in glslang 15+
     substituteInPlace source/slang-glslang/slang-glslang.cpp \
@@ -72,10 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libX11
   ]
-  ++ lib.optionals withLLVM [
-    llvmPackages.llvm
-    llvmPackages.libclang
-  ]
   ++ lib.optionals withGlslang [
     # SPIRV-tools is included in glslang.
     glslang
@@ -110,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSLANG_USE_SYSTEM_MINIZ=ON"
     "-DSLANG_USE_SYSTEM_LZ4=ON"
     (lib.cmakeBool "SLANG_USE_SYSTEM_UNORDERED_DENSE" true)
-    "-DSLANG_SLANG_LLVM_FLAVOR=${if withLLVM then "USE_SYSTEM_LLVM" else "DISABLE"}"
+    "-DSLANG_SLANG_LLVM_FLAVOR=DISABLE"
     # slang-rhi tries to download headers and precompiled binaries for these backends
     "-DSLANG_RHI_ENABLE_OPTIX=OFF"
     "-DSLANG_RHI_ENABLE_VULKAN=OFF"
@@ -149,8 +132,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ niklaskorz ];
     mainProgram = "slangc";
     platforms = lib.platforms.all;
-    # Slang only supports LLVM 14:
-    # https://github.com/shader-slang/slang/blob/v2025.15/docs/building.md#llvm-support
-    broken = withLLVM;
   };
 })
