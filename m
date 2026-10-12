From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] piskel: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:32 +0000
Message-ID: <573090.patch.8c3d3493f7bc@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/8c3d3493f7bc36587c2ca8ee0cd14b097ce678b8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piskel/package.nix | 36 +++++++++++++++++-------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pi/piskel/package.nix b/pkgs/by-name/pi/piskel/package.nix
index ef95c4c1bd8d..38706a523391 100644
--- a/pkgs/by-name/pi/piskel/package.nix
+++ b/pkgs/by-name/pi/piskel/package.nix
@@ -3,23 +3,13 @@
   fetchFromGitHub,
   buildNpmPackage,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
 
   nwjs,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    desktopName = "Piskel";
-    comment = "Easy-to-use sprite editor";
-    name = "piskel";
-    exec = "piskel";
-    icon = "piskel";
-    terminal = false;
-    categories = [ "Graphics" ];
-  };
-in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "piskel";
   # Newest version is 0.15.0 and is years old already (also doesn't build correctly)
   version = "0.15.2-SNAPSHOT-unstable-2026-04-09";
@@ -36,7 +26,22 @@ buildNpmPackage rec {
     "PUPPETEER_SKIP_DOWNLOAD" = "1";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "Piskel";
+      comment = "Easy-to-use sprite editor";
+      name = "piskel";
+      exec = "piskel";
+      icon = "piskel";
+      terminal = false;
+      categories = [ "Graphics" ];
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -46,10 +51,9 @@ buildNpmPackage rec {
     cp -r dest/prod $out/site/dest/
     cp package.json $out/site/
 
-    install -Dm644 ${desktopItem}/share/applications/piskel.desktop -t $out/share/applications
     install -Dm644 src/logo.png $out/share/icons/hicolor/64x64/apps/piskel.png
 
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} \
+    makeWrapper ${nwjs}/bin/nw $out/bin/${finalAttrs.pname} \
       --add-flags $out/site
 
     runHook postInstall
@@ -67,4 +71,4 @@ buildNpmPackage rec {
   };
 
   __structuredAttrs = true;
-}
+})
