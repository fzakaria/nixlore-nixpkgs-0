From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: fix build with `pkgsLLVM`
Date: Sat, 15 Aug 2026 03:39:43 +0000
Message-ID: <552872.patch.cc08ef335f32@nixpkgs.nixlore.dev>
In-Reply-To: <552872@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872/commits/cc08ef335f3216361c19952962254b1f40ba7ab9
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index d300608b5d15..0d039092dbc7 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -18,7 +18,9 @@
   wrapBintoolsWith,
   ...
 }@args:
-
+let
+  inherit (stdenv.hostPlatform) useLLVM;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig";
   inherit version;
@@ -34,10 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    (lib.getDev llvmPackages.llvm.dev)
     ninja
     removeReferencesTo
   ]
+  ++ lib.optional useLLVM (lib.getDev llvmPackages.llvm)
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # provides xcode-select, which is required for SDK detection
     xcbuild
@@ -60,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
     # always link against static build of LLVM
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
+    # use Zig's CMake logic to find the target libraries
+    (lib.cmakeBool "ZIG_USE_LLVM_CONFIG" useLLVM)
   ];
 
   outputs = [
@@ -89,6 +93,17 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace lib/std/zig/system.zig \
       --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
+  ''
+  # Add missing libraries needed by LLVM.
+  + lib.optionalString (lib.versionAtLeast finalAttrs.version "0.16") ''
+    substituteInPlace cmake/Findllvm.cmake \
+      --replace-fail \
+        '  FIND_AND_ADD_LLVM_LIB(LLVMExtensions)' \
+        $'  FIND_AND_ADD_LLVM_LIB(LLVMExtensions)\n  FIND_AND_ADD_LLVM_LIB(Polly)\n  FIND_AND_ADD_LLVM_LIB(PollyISL)'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'find_package(lld 21)' \
+        $'find_package(lld 21)\n\nif(NOT ZIG_USE_LLVM_CONFIG)\n  list(APPEND LLVM_LIBRARIES -lrt -ldl -lm -lz -lxml2)\nendif()'
   '';
 
   postBuild =
