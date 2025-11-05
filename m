From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ispc: mordernize
Date: Wed, 05 Nov 2025 11:46:31 +0000
Message-ID: <458797.patch.5c9380a8756e@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797/commits/5c9380a8756eb6c02b6e2af91808ec6a04247426
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispc/package.nix | 61 +++++++++++++-------------------
 1 file changed, 24 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index 3d0b3dc76cf1..6abce63a8259 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -19,15 +19,15 @@
       [ "sse2-i32x4" ],
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ispc";
   version = "1.28.2";
 
   src = fetchFromGitHub {
     owner = "ispc";
     repo = "ispc";
-    rev = "v${version}";
-    sha256 = "sha256-dmpOvJ5dVhjGKpJ9xw/lXbvk2FgLv2vjzmUExUfLRmo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dmpOvJ5dVhjGKpJ9xw/lXbvk2FgLv2vjzmUExUfLRmo=";
   };
 
   nativeBuildInputs = [
@@ -48,13 +48,6 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace CURSES_CURSES_LIBRARY CURSES_NCURSES_LIBRARY
-    substituteInPlace cmake/GenerateBuiltins.cmake \
-      --replace 'bit 32 64' 'bit 64'
-  '';
-
   inherit testedTargets;
 
   doCheck = true;
@@ -79,39 +72,33 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DFILE_CHECK_EXECUTABLE=${llvmPackages.llvm}/bin/FileCheck"
-    "-DLLVM_AS_EXECUTABLE=${llvmPackages.llvm}/bin/llvm-as"
-    "-DLLVM_CONFIG_EXECUTABLE=${llvmPackages.llvm.dev}/bin/llvm-config"
-    "-DCLANG_EXECUTABLE=${llvmPackages.clang}/bin/clang"
-    "-DCLANGPP_EXECUTABLE=${llvmPackages.clang}/bin/clang++"
-    "-DISPC_INCLUDE_EXAMPLES=OFF"
-    "-DISPC_INCLUDE_UTILS=OFF"
-    (
-      "-DARM_ENABLED="
-      + (if stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32 then "TRUE" else "FALSE")
-    )
-    (
-      "-DX86_ENABLED="
-      + (if stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isx86_32 then "TRUE" else "FALSE")
-    )
+    (lib.cmakeFeature "FILE_CHECK_EXECUTABLE" "${llvmPackages.llvm}/bin/FileCheck")
+    (lib.cmakeFeature "LLVM_AS_EXECUTABLE" "${llvmPackages.llvm}/bin/llvm-as")
+    (lib.cmakeFeature "LLVM_CONFIG_EXECUTABLE" "${llvmPackages.llvm.dev}/bin/llvm-config")
+    (lib.cmakeFeature "CLANG_EXECUTABLE" "${llvmPackages.clang}/bin/clang")
+    (lib.cmakeFeature "CLANGPP_EXECUTABLE" "${llvmPackages.clang}/bin/clang++")
+    (lib.cmakeBool "ISPC_INCLUDE_EXAMPLES" false)
+    (lib.cmakeBool "ISPC_INCLUDE_UTILS" false)
+    (lib.cmakeFeature "ARM_ENABLED=" (
+      if stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32 then "TRUE" else "FALSE"
+    ))
+    (lib.cmakeFeature "X86_ENABLED=" (
+      if stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isx86_32 then "TRUE" else "FALSE"
+    ))
   ];
 
-  meta = with lib; {
-    homepage = "https://ispc.github.io/";
+  meta = {
     description = "Intel 'Single Program, Multiple Data' Compiler, a vectorised language";
-    mainProgram = "ispc";
-    license = licenses.bsd3;
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ]; # TODO: buildable on more platforms?
-    maintainers = with maintainers; [
+    homepage = "https://ispc.github.io/";
+    changelog = "https://github.com/ispc/ispc/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       aristid
       thoughtpolice
       athas
       alexfmpe
     ];
+    mainProgram = "ispc";
+    platforms = with lib.platforms; linux ++ darwin; # TODO: buildable on more platforms?
   };
-}
+})
