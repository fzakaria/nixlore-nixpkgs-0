From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mars-mips: 4.5 -> 4.5.1
Date: Fri, 27 Mar 2026 00:38:53 +0000
Message-ID: <503903.patch.2c9afc74ce45@nixpkgs.nixlore.dev>
In-Reply-To: <503903@nixpkgs.nixlore.dev>
References: <503903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503903/commits/2c9afc74ce457f0d2139e4e97c9609b9ac7fa8e1
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #472984.
---
 pkgs/by-name/ma/mars-mips/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mars-mips/package.nix b/pkgs/by-name/ma/mars-mips/package.nix
index 2465c6dd761e..d956da2bc854 100644
--- a/pkgs/by-name/ma/mars-mips/package.nix
+++ b/pkgs/by-name/ma/mars-mips/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mars-mips";
-  version = "4.5";
+  version = "4.5.1";
 
   src = fetchurl {
-    url = "https://courses.missouristate.edu/KenVollmar/MARS/MARS_${
-      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }_Aug2014/Mars${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}.jar";
+    url = "https://github.com/dpetersanderson/MARS/releases/download/v.${finalAttrs.version}/Mars${
+      lib.replaceStrings [ "." ] [ "_" ] (builtins.substring 0 3 finalAttrs.version)
+    }.jar";
     hash = "sha256-rDQLZ2uitiJGud935i+BrURHvP0ymrU5cWvNCZULcJY=";
   };
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "IDE for programming in MIPS assembly language intended for educational-level use";
     mainProgram = "Mars";
-    homepage = "https://courses.missouristate.edu/KenVollmar/MARS/";
+    homepage = "https://dpetersanderson.github.io/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilytrau ];
