From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/44] ultrastar-creator: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:19 +0000
Message-ID: <565437.patch.32bb07aec5f0@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/32bb07aec5f0309de26ba7965b8f1c2a8f917daa
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultrastar-creator/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastar-creator/package.nix b/pkgs/by-name/ul/ultrastar-creator/package.nix
index f56248fe69c0..4ac349d00b12 100644
--- a/pkgs/by-name/ul/ultrastar-creator/package.nix
+++ b/pkgs/by-name/ul/ultrastar-creator/package.nix
@@ -11,6 +11,7 @@
   libbass,
   libbass_fx,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    copyDesktopItems
     qt6.qmake
     qt6.wrapQtAppsHook
   ];
@@ -87,17 +89,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm644 ../setup/unix/UltraStar-Creator.png $out/share/icons/hicolor/128x128/apps/ultrastar-creator.png
-    ln -s "$desktopItem/share/applications" "$out/share/"
 
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = finalAttrs.pname;
-    desktopName = "UltraStar-Creator";
-    exec = "UltraStar-Creator";
-    icon = "ultrastar-creator";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      desktopName = "UltraStar-Creator";
+      exec = "UltraStar-Creator";
+      icon = "ultrastar-creator";
+    })
+  ];
 
   meta = {
     mainProgram = "UltraStar-Creator";
