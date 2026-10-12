From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] betaflight-configurator: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:26 +0000
Message-ID: <573090.patch.73b697a614ae@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/73b697a614ae522029079d4c3f72470ca8591e32
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-configurator/package.nix    | 39 ++++++++++---------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index 1ef369d7f25f..88aade30c7de 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -4,28 +4,18 @@
   fetchurl,
   unzip,
   makeDesktopItem,
+  copyDesktopItems,
   nwjs,
   wrapGAppsHook3,
   gsettings-desktop-schemas,
   gtk3,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "betaflight-configurator";
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    comment = "Betaflight configuration tool";
-    desktopName = "Betaflight Configurator";
-    genericName = "Flight controller configuration tool";
-  };
-in
-stdenv.mkDerivation rec {
-  inherit pname;
   version = "10.10.0";
   src = fetchurl {
-    url = "https://github.com/betaflight/${pname}/releases/download/${version}/${pname}_${version}_linux64-portable.zip";
+    url = "https://github.com/betaflight/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_${finalAttrs.version}_linux64-portable.zip";
     sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
   };
 
@@ -37,6 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     wrapGAppsHook3
     unzip
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -44,16 +35,26 @@ stdenv.mkDerivation rec {
     gtk3
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      exec = finalAttrs.pname;
+      icon = finalAttrs.pname;
+      comment = "Betaflight configuration tool";
+      desktopName = "Betaflight Configurator";
+      genericName = "Flight controller configuration tool";
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin \
-             $out/opt/${pname}
+             $out/opt/${finalAttrs.pname}
 
-    cp -r . $out/opt/${pname}/
-    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
-    cp -r ${desktopItem}/share/applications $out/share/
+    cp -r . $out/opt/${finalAttrs.pname}/
+    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${finalAttrs.pname}.png
 
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
+    makeWrapper ${nwjs}/bin/nw $out/bin/${finalAttrs.pname} --add-flags $out/opt/${finalAttrs.pname}
     runHook postInstall
   '';
 
@@ -71,4 +72,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ wucke13 ];
     platforms = lib.platforms.linux;
   };
-}
+})
