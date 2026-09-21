From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Mon, 21 Sep 2026 13:03:24 +0000
Message-ID: <478659.c5760925995@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-5760925995
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the following patch I no longer have failures compiling compiler-rt
```diff
From 002f8f85dfbef9ebe21589698f7b517dab7b23c4 Mon Sep 17 00:00:00 2001
From: Jacob Abel <jacobabel@nullpo.dev>
Date: Sun, 20 Sep 2026 16:59:00 -0400
Subject: [PATCH] pkgsCross.x86_64-windows: Fix LLVM build

Signed-off-by: Jacob Abel <jacobabel@nullpo.dev>
---
 .../compilers/llvm/common/compiler-rt/default.nix        | 9 +++++++++
 .../compilers/llvm/common/libunwind/default.nix          | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index e04c667ff0ca..01571c42e478 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -14,6 +14,7 @@
   libcxx,
   linuxHeaders,
   freebsd,
+  windows,

   # Some platforms have switched to using compiler-rt, but still want a
   # libgcc.a for ABI compat purposes. The use case would be old code that
@@ -146,10 +147,18 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index e4c1ee1c3c9b..dfb9d5519226 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -63,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LIBUNWIND_ENABLE_SHARED" enableShared)
     (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libunwind")
   ]
+  ++ lib.optionals stdenv.hostPlatform.useLLVM [
+    #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
+    (lib.cmakeFeature "CMAKE_TRY_COMPILE_TARGET_TYPE" "STATIC_LIBRARY")
+  ]
   ++ devExtraCmakeFlags;

   postInstall =
--
2.54.0
```
but now I get the following failure in libunwind
```
-- Configuring done (7.1s)
CMake Error:
  Running

   '/nix/store/r8a159fqvj0mpczq0dq8d3dwdd2rsz8c-ninja-1.13.2/bin/ninja' '-C' '/build/libunwind-src-23.1.0/runtimes/build' '-t' 'recompact'

  failed with:

   ninja: error: build.ninja:612: multiple rules generate lib/unwind.lib
```
