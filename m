From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Thu, 21 May 2026 17:07:13 +0000
Message-ID: <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
In-Reply-To: <522724@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724/commits/4de08acc3d1a5cd9d8f82e3a920a73a0fe39dd7a
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode 1.15.7 opencode/big-pickle
---
 pkgs/by-name/ch/chatzone-desktop/package.nix | 42 ++++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
index e20aba141a7c..7284c0c2947a 100644
--- a/pkgs/by-name/ch/chatzone-desktop/package.nix
+++ b/pkgs/by-name/ch/chatzone-desktop/package.nix
@@ -1,30 +1,29 @@
 {
   lib,
-  appimageTools,
   fetchurl,
+  appimageTools,
+  electron,
   stdenvNoCC,
   makeDesktopItem,
   copyDesktopItems,
-  makeWrapper,
+  makeBinaryWrapper,
 }:
 
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chatzone-desktop";
   version = "5.6.2";
-  src = fetchurl {
-    url = "https://ir.ozone.ru/s3/chatzone-clients/ci/5.6.2/1175/chatzone-desktop-linux-5.6.2.AppImage";
-    hash = "sha256-2t3mp0snHn2NxVFCcU1XQ5h3rUCb4gXjKbF43p9W8ZU=";
-  };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-stdenvNoCC.mkDerivation {
-  inherit pname version;
 
-  src = appimageTools.wrapType2 { inherit pname version src; };
+  src = appimageTools.extract {
+    inherit (finalAttrs) pname version;
+    src = fetchurl {
+      url = "https://ir.ozone.ru/s3/chatzone-clients/ci/5.6.2/1175/chatzone-desktop-linux-5.6.2.AppImage";
+      hash = "sha256-2t3mp0snHn2NxVFCcU1XQ5h3rUCb4gXjKbF43p9W8ZU=";
+    };
+  };
 
   nativeBuildInputs = [
     copyDesktopItems
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   desktopItems = [
@@ -49,15 +48,16 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/
-    cp -r bin $out/bin
+    mkdir -p "$out/opt/chatzone-desktop" "$out/bin"
+
+    cp -r --no-preserve=mode resources "$out/opt/chatzone-desktop/"
 
-    mkdir -p $out/share/chatzone-desktop/
-    cp ${appimageContents}/app_icon.png $out/share/chatzone-desktop/
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp -r --no-preserve=mode usr/share/icons "$out/share"
 
-    wrapProgram $out/bin/chatzone-desktop \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    makeWrapper "${electron}/bin/electron" "$out/bin/chatzone-desktop" \
+      --add-flags "$out/opt/chatzone-desktop/resources/app.asar" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --inherit-argv0
 
     runHook postInstall
   '';
@@ -72,4 +72,4 @@ stdenvNoCC.mkDerivation {
     maintainers = [ lib.maintainers.progrm_jarvis ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
