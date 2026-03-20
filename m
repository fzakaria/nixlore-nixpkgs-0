From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] irpf: move icon to spec-compliant location
Date: Fri, 20 Mar 2026 21:15:33 +0000
Message-ID: <501768.patch.9d4b29eb1135@nixpkgs.nixlore.dev>
In-Reply-To: <501768@nixpkgs.nixlore.dev>
References: <501768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501768/commits/9d4b29eb1135719fbab825922ffd5d71944aac19
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31a29bdfe7d637dfcbea3973adb214e9d9dc46fe)
---
 pkgs/by-name/ir/irpf/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ir/irpf/package.nix b/pkgs/by-name/ir/irpf/package.nix
index cbe38fe3ecb1..0e9c6d12aa15 100644
--- a/pkgs/by-name/ir/irpf/package.nix
+++ b/pkgs/by-name/ir/irpf/package.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   unzip,
   xdg-utils,
+  imagemagick,
   writeScript,
 }:
 
@@ -40,13 +41,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     unzip
     makeWrapper
     copyDesktopItems
+    imagemagick
   ];
 
   desktopItems = [
     (makeDesktopItem {
       name = "irpf";
       exec = "irpf";
-      icon = "rfb64";
+      icon = "rfb";
       desktopName = "Imposto de Renda Pessoa Física";
       comment = "Programa Oficial da Receita para elaboração do IRPF";
       categories = [ "Office" ];
@@ -72,9 +74,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --set _JAVA_AWT_WM_NONREPARENTING 1 \
       --set AWT_TOOLKIT MToolkit
 
-    mkdir -p $out/share/pixmaps
-    unzip -j lib/ppgd-icones-4.0.jar icones/rfb64.png -d $out/share/pixmaps
-
+    mkdir -p $out/share/icons/hicolor/{96x96,72x72,32x32}/apps
+    unzip -jp lib/ppgd-icones-4.0.jar icones/rfb64.png | magick - -background none -gravity center -extent 96x96 $out/share/icons/hicolor/96x96/apps/rfb.png
+    unzip -jp lib/ppgd-icones-4.0.jar icones/rfb48.png | magick - -background none -gravity center -extent 72x72 $out/share/icons/hicolor/72x72/apps/rfb.png
+    unzip -j lib/ppgd-icones-4.0.jar icones/rfb.png -d $out/share/icons/hicolor/32x32/apps
     runHook postInstall
   '';
 
