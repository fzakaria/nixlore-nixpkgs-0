From: "Jacob Abel" <jacobabel@nullpo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsCross.x86_64-windows: Fix LLVM build
Date: Sun, 27 Sep 2026 22:46:17 +0000
Message-ID: <567686.patch.3ee39e23b905@nixpkgs.nixlore.dev>
In-Reply-To: <567686@nixpkgs.nixlore.dev>
References: <567686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567686/commits/3ee39e23b905ade684136b5de6edd17d22e46100
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jacob Abel <jacobabel@nullpo.dev>
---
 .../llvm/common/compiler-rt/default.nix       |  9 +++
 .../compilers/llvm/common/default.nix         | 57 ++++++++-----------
 .../compilers/llvm/common/libcxx/default.nix  | 24 +++++---
 3 files changed, 49 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 3e051ad2c88e..5589393b7e97 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -14,6 +14,7 @@
   libcxx,
   linuxHeaders,
   freebsd,
+  windows,
 
   # Some platforms have switched to using compiler-rt, but still want a
   # libgcc.a for ABI compat purposes. The use case would be old code that
@@ -150,10 +151,18 @@ stdenv.mkDerivation (finalAttrs: {
         # wrong, or perhaps there is a way to provide an assert.h.
         "-Wno-error=implicit-function-declaration"
       ]
+      ++ lib.optionals (useLLVM && stdenv.targetPlatform.isWindows) [
+        "-isystem ${windows.sdk}/crt/include"
+        "-isystem ${windows.sdk}/sdk/include"
+        "-isystem ${windows.sdk}/sdk/include/ucrt"
+      ]
     );
 
     # Work around clang’s trying to invoke unprefixed-ld on Darwin when `-target` is passed.
     NIX_CFLAGS_LINK = lib.optionalString (stdenv.hostPlatform.isDarwin) "--ld-path=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld";
+  }
+  // lib.optionalAttrs (stdenv.targetPlatform.isWindows && stdenv.cc.bintools.isLLVM) {
+    RC = "${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}windres";
   };
 
   cmakeFlags = [
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 9afc972ce7c3..1e0b04ce89d9 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -159,6 +159,13 @@ makeScopeWithSplicing' {
 
       bintoolsNoLibc' = if bootBintoolsNoLibc == null then self.bintoolsNoLibc else bootBintoolsNoLibc;
       bintools' = if bootBintools == null then self.bintools else bootBintools;
+
+      useLibUnwind = (
+        !stdenv.targetPlatform.isWasm
+        && !stdenv.targetPlatform.isFreeBSD
+        && !stdenv.targetPlatform.isWindows
+      );
+
     in
     {
       inherit (metadata) release_version;
@@ -290,7 +297,7 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetLlvmPackages.compiler-rt
         ]
-        ++ lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD) [
+        ++ lib.optionals useLibUnwind [
           targetLlvmPackages.libunwind
         ];
         extraBuildCommands = mkExtraBuildCommands cc;
@@ -299,17 +306,11 @@ makeScopeWithSplicing' {
           "-Wno-unused-command-line-argument"
           "-B${targetLlvmPackages.compiler-rt}/lib"
         ]
-        ++ lib.optional (
-          !stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD
-        ) "--unwindlib=libunwind"
-        ++ lib.optional (
-          !stdenv.targetPlatform.isWasm
-          && !stdenv.targetPlatform.isFreeBSD
-          && stdenv.targetPlatform.useLLVM or false
-        ) "-lunwind"
+        ++ (lib.optional useLibUnwind "--unwindlib=libunwind")
+        ++ (lib.optional (useLibUnwind && stdenv.targetPlatform.useLLVM) "-lunwind")
         ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
         nixSupport.cc-ldflags =
-          lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD) [
+          lib.optionals useLibUnwind [
             "-L${targetLlvmPackages.libunwind}/lib"
           ]
           ++ lib.optional stdenv.targetPlatform.isMinGW "-L${targetLlvmPackages.compiler-rt}/lib";
@@ -326,32 +327,21 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetLlvmPackages.compiler-rt-no-libc
         ]
-        ++
-          lib.optionals
-            (
-              !stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD && !stdenv.targetPlatform.isDarwin
-            )
-            [
-              targetLlvmPackages.libunwind
-            ];
+        ++ lib.optionals (useLibUnwind && !stdenv.targetPlatform.isDarwin) [
+          targetLlvmPackages.libunwind
+        ];
         extraBuildCommands = mkExtraBuildCommandsBasicRt cc;
         nixSupport.cc-cflags = [
           "-rtlib=compiler-rt"
           "-Wno-unused-command-line-argument"
           "-B${targetLlvmPackages.compiler-rt-no-libc}/lib"
         ]
-        ++ lib.optional (
-          !stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD && !stdenv.targetPlatform.isDarwin
-        ) "--unwindlib=libunwind"
-        ++ lib.optional (
-          !stdenv.targetPlatform.isWasm
-          && !stdenv.targetPlatform.isFreeBSD
-          && stdenv.targetPlatform.useLLVM or false
-        ) "-lunwind"
+        ++ (lib.optional (useLibUnwind && !stdenv.targetPlatform.isDarwin) "--unwindlib=libunwind")
+        ++ (lib.optional (useLibUnwind && stdenv.targetPlatform.useLLVM) "-lunwind")
         ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
-        nixSupport.cc-ldflags = lib.optionals (
-          !stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD && !stdenv.targetPlatform.isDarwin
-        ) [ "-L${targetLlvmPackages.libunwind}/lib" ];
+        nixSupport.cc-ldflags = lib.optionals (useLibUnwind && !stdenv.targetPlatform.isDarwin) [
+          "-L${targetLlvmPackages.libunwind}/lib"
+        ];
       };
 
       clangWithLibcAndBasicRt = wrapCCWith rec {
@@ -467,14 +457,15 @@ makeScopeWithSplicing' {
             overrideCC stdenv buildLlvmPackages.clangWithLibcAndBasicRt;
       };
 
-      libunwind = callPackage ./libunwind {
-        stdenv = overrideCC stdenv buildLlvmPackages.clangWithLibcAndBasicRt;
-      };
-
       openmp = callPackage ./openmp { };
 
       mlir = callPackage ./mlir { };
     }
+    // lib.optionalAttrs useLibUnwind {
+      libunwind = callPackage ./libunwind {
+        stdenv = overrideCC stdenv buildLlvmPackages.clangWithLibcAndBasicRt;
+      };
+    }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "19") {
       bolt = callPackage ./bolt { };
     }
diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0273026d0e81..93dbb6c4503b 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -13,6 +13,7 @@
   fixDarwinDylibNames,
   version,
   freebsd,
+  windows,
   cxxabi ? if stdenv.hostPlatform.isFreeBSD then freebsd.libcxxrt else null,
   libunwind,
   enableShared ? stdenv.hostPlatform.hasSharedLibraries,
@@ -27,11 +28,16 @@
 # https://github.com/NixOS/nixpkgs/issues/269548
 assert cxxabi == null || !stdenv.hostPlatform.isDarwin;
 let
-  cxxabiName = "lib${if cxxabi == null then "cxxabi" else cxxabi.libName}";
-  runtimes = [ "libcxx" ] ++ lib.optional (cxxabi == null) "libcxxabi";
 
   # Note: useLLVM is likely false for Darwin but true under pkgsLLVM
   useLLVM = stdenv.hostPlatform.useLLVM or false;
+  useLibUnwind = (
+    !stdenv.hostPlatform.isWasm && !stdenv.hostPlatform.isFreeBSD && !stdenv.hostPlatform.isWindows
+  );
+  isMsvc = stdenv.hostPlatform.isWindows && useLLVM;
+
+  cxxabiName = "lib${if cxxabi == null then "cxxabi" else cxxabi.libName}";
+  runtimes = [ "libcxx" ] ++ lib.optional (cxxabi == null && !isMsvc) "libcxxabi";
 
   cxxabiCMakeFlags = [
     (lib.cmakeBool "LIBCXXABI_USE_LLVM_UNWINDER" false)
@@ -50,10 +56,10 @@ let
   ];
 
   cxxCMakeFlags = [
-    (lib.cmakeFeature "LIBCXX_CXX_ABI" cxxabiName)
+    (lib.cmakeFeature "LIBCXX_CXX_ABI" (if isMsvc then "none" else cxxabiName))
     (lib.cmakeBool "LIBCXX_ENABLE_SHARED" enableShared)
     # https://github.com/llvm/llvm-project/issues/55245
-    (lib.cmakeBool "LIBCXX_ENABLE_STATIC_ABI_LIBRARY" stdenv.hostPlatform.isWindows)
+    (lib.cmakeBool "LIBCXX_ENABLE_STATIC_ABI_LIBRARY" (stdenv.hostPlatform.isWindows && !isMsvc))
   ]
   ++ lib.optionals (cxxabi == null) [
     # Include libc++abi symbols within libc++.a for static linking libc++;
@@ -72,15 +78,17 @@ let
       [
         (lib.cmakeFeature "LIBCXX_ADDITIONAL_LIBRARIES" "gcc_s")
       ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+  ++ lib.optionals (!useLibUnwind) [
     # Name and documentation claim this is for libc++abi, but its man effect is adding `-lunwind`
     # to the libc++.so linker script. We want FreeBSD's so-called libgcc instead of libunwind.
     (lib.cmakeBool "LIBCXXABI_USE_LLVM_UNWINDER" false)
   ]
   ++ lib.optionals useLLVM [
     (lib.cmakeBool "LIBCXX_USE_COMPILER_RT" true)
+    #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
+    (lib.cmakeFeature "CMAKE_TRY_COMPILE_TARGET_TYPE" "STATIC_LIBRARY")
   ]
-  ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isFreeBSD) [
+  ++ lib.optionals useLibUnwind [
     (lib.cmakeFeature "LIBCXX_ADDITIONAL_LIBRARIES" "unwind")
   ]
   ++ lib.optionals stdenv.hostPlatform.isWasm [
@@ -101,7 +109,7 @@ let
     (lib.cmakeBool "UNIX" true) # Required otherwise libc++ fails to detect the correct linker
   ]
   ++ cxxCMakeFlags
-  ++ lib.optionals (cxxabi == null) cxxabiCMakeFlags
+  ++ lib.optionals ((cxxabi == null) && !isMsvc) cxxabiCMakeFlags
   ++ devExtraCmakeFlags;
 
 in
@@ -160,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cxxabi
   ]
-  ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm && !stdenv.hostPlatform.isFreeBSD) [
+  ++ lib.optionals (useLLVM && useLibUnwind) [
     libunwind
   ];
 
