From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.compiler-rt: do not pull in python on Windows
Date: Fri, 30 Oct 2026 12:58:16 +0000
Message-ID: <580968.patch.59ae0951e158@nixpkgs.nixlore.dev>
In-Reply-To: <580968@nixpkgs.nixlore.dev>
References: <580968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580968/commits/59ae0951e1581ba11b7416de265cf773fdcbad31
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This restriction now is the same as the condition that marks Python as broken.
---
 .../compilers/llvm/common/compiler-rt/default.nix     | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 0dac2d3da2ac..55395e16f1dc 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -60,6 +60,14 @@ let
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
   inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
+  havePython3 =
+    # Python is not available for the following reasons:
+    # static build on aarch64-darwin breaks with:
+    # configure: error: C compiler cannot create executables
+    !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
+    &&
+      # mingw patches only apply to Python 3.11 currently
+      !stdenv.hostPlatform.isWindows;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -130,7 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
   buildInputs =
     lib.optionals
-      (!stdenv.hostPlatform.useLLVM && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic))
+      # python3 is only used to patch shebangs for helper scripts, only include it if possible
+      (havePython3 && !stdenv.hostPlatform.useLLVM)
       [
         python3 # FIXME: infinite recursion for pkgsLLVM
       ]
