From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openlist.frontend: switch to buildNpmPackage
Date: Sun, 26 Apr 2026 13:19:28 +0000
Message-ID: <513694.patch.201c02065028@nixpkgs.nixlore.dev>
In-Reply-To: <513694@nixpkgs.nixlore.dev>
References: <513694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513694/commits/201c02065028c70f6c315c49c9a37570846df980
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8771a9c4a6fab8df92a73ed2a0939198e1878ace)
---
 pkgs/by-name/op/openlist/frontend.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/openlist/frontend.nix b/pkgs/by-name/op/openlist/frontend.nix
index 85eeb706d3fa..784c7ab3941b 100644
--- a/pkgs/by-name/op/openlist/frontend.nix
+++ b/pkgs/by-name/op/openlist/frontend.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenvNoCC,
+  buildNpmPackage,
   fetchFromGitHub,
   fetchzip,
 
@@ -9,7 +9,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
+buildNpmPackage (finalAttrs: {
   pname = "openlist-frontend";
   version = "4.1.10";
 
@@ -26,12 +26,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
+  postPatch = ''
+    cp -r ${finalAttrs.i18n}/* src/lang/
+  '';
+
   nativeBuildInputs = [
     nodejs
-    pnpmConfigHook
     pnpm_9
   ];
 
+  npmDeps = null;
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_9;
@@ -39,14 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-xylF+Z7Fkx/bFYPlzqfGrl051ZLKzPgdlF7U8vKtQq8=";
   };
 
-  buildPhase = ''
-    runHook preBuild
-
-    cp -r ${finalAttrs.i18n}/* src/lang/
-    pnpm build
-
-    runHook postBuild
-  '';
+  npmConfigHook = pnpmConfigHook;
 
   installPhase = ''
     runHook preInstall
@@ -62,5 +59,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OpenListTeam/OpenList-Frontend";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
+    inherit (nodejs.meta) platforms;
   };
 })
