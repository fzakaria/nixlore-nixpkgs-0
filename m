From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] chatzone-desktop: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:11 +0000
Message-ID: <553377.patch.f0ae7833f844@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/f0ae7833f844a4cd4b5644acfda48b958e99e632
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatzone-desktop/package.nix | 25 +++++---------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
index 53ea8958ed40..fe83e06b67e0 100644
--- a/pkgs/by-name/ch/chatzone-desktop/package.nix
+++ b/pkgs/by-name/ch/chatzone-desktop/package.nix
@@ -2,25 +2,19 @@
   lib,
   appimageTools,
   fetchurl,
-  stdenvNoCC,
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "chatzone-desktop";
   version = "5.7.0";
+
   src = fetchurl {
     url = "https://ir.ozone.ru/s3/chatzone-clients/ci/5.7.0/1258/chatzone-desktop-linux-5.7.0.AppImage";
     hash = "sha256-t8qAdrvs1M9NuaQYZj+pCaYiSb4TZc7rY1rJVjSYaAE=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-stdenvNoCC.mkDerivation {
-  inherit pname version;
-
-  src = appimageTools.wrapType2 { inherit pname version src; };
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -46,20 +40,13 @@ stdenvNoCC.mkDerivation {
     })
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/
-    cp -r bin $out/bin
-
+  extraInstallCommands = ''
     mkdir -p $out/share/chatzone-desktop/
-    cp ${appimageContents}/app_icon.png $out/share/chatzone-desktop/
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    cp ${finalAttrs.contents}/app_icon.png $out/share/chatzone-desktop/
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
     wrapProgram $out/bin/chatzone-desktop \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    runHook postInstall
   '';
 
   meta = {
@@ -72,4 +59,4 @@ stdenvNoCC.mkDerivation {
     maintainers = [ lib.maintainers.progrm_jarvis ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
