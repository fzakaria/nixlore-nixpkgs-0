From: "Robin Heggelund Hansen" <git@heghan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gren: refactor
Date: Thu, 26 Mar 2026 07:28:09 +0000
Message-ID: <503632.patch.f2cee1d2a529@nixpkgs.nixlore.dev>
In-Reply-To: <503632@nixpkgs.nixlore.dev>
References: <503632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503632/commits/f2cee1d2a529622a7814cb0c85a6a9161dc909ca
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce the size of the derivation by using `nodejs-slim` instead of `nodejs`
(gren doesn't require nodejs package management in any way), and by using
`haskell.lib.justStaticExecutables` for the backend program.
---
 pkgs/by-name/gr/gren/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
index 84ad7637623c..ed89bd35cf57 100644
--- a/pkgs/by-name/gr/gren/package.nix
+++ b/pkgs/by-name/gr/gren/package.nix
@@ -3,8 +3,9 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
-  nodejs,
+  nodejs-slim,
   git,
+  haskell,
   haskellPackages,
   versionCheckHook,
 }:
@@ -20,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eWs2Qsg3jCrBWAP7GAtBkG8RSoljjES6EpdN4IfpxaA=";
   };
 
-  buildInputs = [ nodejs ];
+  buildInputs = [
+    nodejs-slim
+    git
+  ];
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -32,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     wrapProgram $out/bin/gren \
       --set-default GREN_BIN ${lib.getExe finalAttrs.passthru.backend} \
-      --suffix PATH : ${lib.makeBinPath [ git ]}
 
     runHook postInstall
   '';
@@ -42,7 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/gren";
 
   passthru = {
-    backend = haskellPackages.callPackage ./generated-backend-package.nix { };
+    backend = haskell.lib.justStaticExecutables (
+      haskellPackages.callPackage ./generated-backend-package.nix { }
+    );
     updateScript = ./update.sh;
   };
 
@@ -50,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Programming language for simple and correct applications";
     homepage = "https://gren-lang.org";
     license = lib.licenses.bsd3;
-    platforms = lib.intersectLists haskellPackages.ghc.meta.platforms nodejs.meta.platforms;
+    platforms = lib.intersectLists haskellPackages.ghc.meta.platforms nodejs-slim.meta.platforms;
     mainProgram = "gren";
     maintainers = with lib.maintainers; [
       robinheghan
