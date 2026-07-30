From: =?utf-8?b?0JTQuNC80LAg0Kgu?= <dima.o.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcaselector: add desktop entry and icon
Date: Thu, 30 Jul 2026 18:18:14 +0000
Message-ID: <547481.patch.5c0a359b3b57@nixpkgs.nixlore.dev>
In-Reply-To: <547481@nixpkgs.nixlore.dev>
References: <547481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547481/commits/5c0a359b3b57fe9959cffc0068e5a912304f7661
X-GitHub-Login: sh-dima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcaselector/package.nix | 30 +++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcaselector/package.nix b/pkgs/by-name/mc/mcaselector/package.nix
index 12fe6b32bbfb..81ca0abfa0f9 100644
--- a/pkgs/by-name/mc/mcaselector/package.nix
+++ b/pkgs/by-name/mc/mcaselector/package.nix
@@ -3,17 +3,26 @@
   stdenvNoCC,
   fetchurl,
   makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
   wrapGAppsHook3,
   jre,
 }:
 let
+  version = "2.8";
+
   jre' = jre.override {
     enableJavaFX = true;
   };
+
+  icon = fetchurl {
+    url = "https://github.com/Querz/mcaselector/raw/${version}/installer/linux/icon.png";
+    hash = "sha256-nUHTxFHKhp//AL3/B43iXPmp/gcCQPgrEqGAV23U/Vs=";
+  };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mcaselector";
-  version = "2.8";
+  inherit version;
 
   src = fetchurl {
     url = "https://github.com/Querz/mcaselector/releases/download/${finalAttrs.version}/mcaselector-${finalAttrs.version}.jar";
@@ -27,6 +36,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     jre'
     makeWrapper
     wrapGAppsHook3
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "mcaselector";
+      desktopName = "MCA Selector";
+      comment = "Select, edit, and export chunks of your Minecraft world";
+      exec = "mcaselector";
+      icon = "mcaselector";
+      categories = [
+        "Game"
+        "Java"
+      ];
+      startupWMClass = "net.querz.mcaselector.ui.Window";
+    })
   ];
 
   dontWrapGApps = true;
@@ -34,8 +59,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,lib/mcaselector}
+    mkdir -p $out/{bin,lib/mcaselector,share/icons/hicolor/512x512/apps}
     cp $src $out/lib/mcaselector/mcaselector.jar
+    cp ${icon} $out/share/icons/hicolor/512x512/apps/mcaselector.png
 
     runHook postInstall
   '';
