From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboost: modernize
Date: Sun, 04 Oct 2026 08:29:10 +0000
Message-ID: <570094.patch.71b31ce618f2@nixpkgs.nixlore.dev>
In-Reply-To: <570094@nixpkgs.nixlore.dev>
References: <570094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570094/commits/71b31ce618f238ee121ced96ad799d9a212f933a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xg/xgboost/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 1e88515648bc..a7ad4b644c32 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -12,6 +12,7 @@
   rLibrary ? false,
   cudaPackages,
   llvmPackages,
+  testers,
   R,
   rPackages,
 }:
@@ -32,7 +33,6 @@ let
 in
 
 effectiveStdenv.mkDerivation (finalAttrs: {
-  pnameBase = "xgboost";
   # prefix with r when building the R library
   # The R package build results in a special xgboost.so file
   # that contains a subset of the .so file use for the CLI
@@ -101,7 +101,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals rLibrary [ (lib.cmakeBool "R_LIB" true) ];
 
   preConfigure = lib.optionalString rLibrary ''
-    substituteInPlace cmake/RPackageInstall.cmake.in --replace "CMD INSTALL" "CMD INSTALL -l $out/library"
+    substituteInPlace cmake/RPackageInstall.cmake.in --replace-fail "CMD INSTALL" "CMD INSTALL -l $out/library"
     export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
   '';
 
@@ -203,11 +203,21 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     fi
   '';
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "xgboost" ];
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Scalable, Portable and Distributed Gradient Boosting (GBDT, GBRT or GBM) Library";
     homepage = "https://github.com/dmlc/xgboost";
+    changelog = "https://github.com/dmlc/xgboost/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     mainProgram = "xgboost";
+    pkgConfigModules = [ "xgboost" ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       nviets
