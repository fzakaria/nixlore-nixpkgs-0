From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llvmPackages.compiler-rt: build ARM64X on ARM64EC
Date: Wed, 09 Dec 2026 18:24:58 +0000
Message-ID: <599956.patch.9454c695837c@nixpkgs.nixlore.dev>
In-Reply-To: <599956@nixpkgs.nixlore.dev>
References: <599956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599956/commits/9454c695837cc581a0ec8461b31c289bf0043f68
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix     | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 7ecfdee983cb..532a39d36142 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -254,6 +254,17 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
     (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
   ]
+  # Build ARM64EC as ARM64X to support applications that want to build for ARM64X. This is supported only by Clang 23+.
+  ++
+    lib.optionals
+      (
+        stdenv.hostPlatform.isWindows && stdenv.hostPlatform.isEC && lib.versionAtLeast release_version "23"
+      )
+      [
+        (lib.cmakeFeature "CMAKE_ASM_FLAGS_INIT" "-marm64x")
+        (lib.cmakeFeature "CMAKE_C_FLAGS_INIT" "-marm64x")
+        (lib.cmakeFeature "CMAKE_CXX_FLAGS_INIT" "-marm64x")
+      ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
     # LLVM expects to find the compiler-rt builtins in the per-target runtime folder for ARM64EC.
     (lib.cmakeBool "LLVM_ENABLE_PER_TARGET_RUNTIME_DIR" true)
