From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_18.compiler-rt: fix Darwin build
Date: Sat, 07 Nov 2026 19:30:00 +0000
Message-ID: <584655.patch.bbdeba44b36c@nixpkgs.nixlore.dev>
In-Reply-To: <584655@nixpkgs.nixlore.dev>
References: <584655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584655/commits/bbdeba44b36c6e5cf6dbff26137ec157d46c7393
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.7
(cherry picked from commit db55912538f5f8d3d200ddfb9dab84fbb32326fb)
---
 .../llvm/common/compiler-rt/default.nix       | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 6d476ac3f037..f00a85cdcd82 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -155,12 +155,28 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals noSanitizers [
     (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" false)
   ]
-  ++ lib.optionals ((useLLVM && !haveLibcxx) || !haveLibc || bareMetal || isMusl || isDarwinStatic) [
-    (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
-    (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
-    (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
-    (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
-  ]
+  ++
+    lib.optionals
+      (
+        (useLLVM && !haveLibcxx)
+        || !haveLibc
+        || bareMetal
+        || isMusl
+        || isDarwinStatic
+        # On Darwin, `darwin.libcxx` is the libcxx shipped inside the Apple SDK,
+        # so it is bumped together with the SDK. In libcxx 21 (Apple SDK 26.4+),
+        # the fallbacks for `__builtin_ctzg`/`__builtin_clzg` were removed because
+        # clang 18 support was dropped: https://github.com/llvm/llvm-project/pull/133920
+        # Clang 18 itself doesn't recognize those builtins, so the C++ components
+        # of compiler-rt 18 (which include `<algorithm>` etc.) fail to compile.
+        || (lib.versions.major release_version == "18" && stdenv.hostPlatform.isDarwin)
+      )
+      [
+        (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
+        (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
+        (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
+        (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
+      ]
   ++ lib.optionals (!haveLibc || bareMetal) [
     (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
     (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
