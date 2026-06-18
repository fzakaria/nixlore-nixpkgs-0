From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: modernize, build with fuse3
Date: Thu, 18 Jun 2026 23:17:26 +0000
Message-ID: <533138.patch.ad845e4f3d3d@nixpkgs.nixlore.dev>
In-Reply-To: <533138@nixpkgs.nixlore.dev>
References: <533138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533138/commits/ad845e4f3d3db0da0e324b40f1f2ca7dd0b5639f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veracrypt/package.nix | 28 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index 25bfcf8663b8..4ed9843fc890 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   makeself,
   yasm,
-  fuse,
+  fuse3,
   wxwidgets_3_2,
   lvm2,
   replaceVars,
@@ -21,9 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "veracrypt";
   version = "1.26.29";
 
-  src = fetchurl {
-    url = "https://launchpad.net/veracrypt/trunk/${finalAttrs.version}/+download/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";
-    hash = "sha256-YIJnMeKYK0vSMeOTDoWkQ5EWljhnGhsgDFGPjItGyyo=";
+  src = fetchFromGitHub {
+    owner = "veracrypt";
+    repo = "VeraCrypt";
+    tag = "VeraCrypt_${finalAttrs.version}";
+    hash = "sha256-Q+WUz8F63cP9/KlZUn9xLu2V9wO4FeY7AtErE1T9Km4=";
   };
 
   patches = [
@@ -40,7 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./nix-system-paths.patch
   ];
 
-  sourceRoot = "src";
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  buildFlags = [ "WITHFUSE3=1" ];
 
   nativeBuildInputs = [
     makeself
@@ -49,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
   buildInputs = [
-    fuse
+    fuse3
     lvm2
     wxwidgets_3_2
     pcsclite
@@ -70,10 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Free Open-Source filesystem on-the-fly encryption";
     homepage = "https://www.veracrypt.fr/";
-    license = with lib.licenses; [
-      asl20 # and
-      unfree # TrueCrypt License version 3.0
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        asl20 # and
+        unfree # TrueCrypt License version 3.0
+      ];
     maintainers = [ lib.maintainers.ryand56 ];
     platforms = lib.platforms.linux;
   };
