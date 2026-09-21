From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/44] yarg: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:15 +0000
Message-ID: <565437.patch.69ea5c01d8e7@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/69ea5c01d8e7605bc776717fbe50d7d70dbe3de2
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarg/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 5ed47557f887..84609f3e7943 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   autoPatchelfHook,
+  copyDesktopItems,
   alsa-lib,
   gtk3,
   zlib,
@@ -34,7 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xIWiQe0GSt6S9j2Xte/p+FHuO07Tv69zxS+OdNEI1sI=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+  ];
 
   buildInputs = [
     # Load-time libraries (loaded from DT_NEEDED section in ELF binary)
@@ -60,14 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "yarg";
-    desktopName = "YARG";
-    comment = finalAttrs.meta.description;
-    icon = "yarg";
-    exec = "yarg";
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "yarg";
+      desktopName = "YARG";
+      comment = finalAttrs.meta.description;
+      icon = "yarg";
+      exec = "yarg";
+      categories = [ "Game" ];
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -79,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r YARG_Data "$out/share/yarg"
     ln -s "$out/share/yarg" "$out/bin/yarg_Data"
     ln -s "$out/share/yarg/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/yarg.png"
-    install -Dm644 "$desktopItem/share/applications/yarg.desktop" "$out/share/applications/yarg.desktop"
 
     runHook postInstall
   '';
