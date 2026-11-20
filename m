From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam-rom-manager: use finalAttrs
Date: Fri, 20 Nov 2026 21:14:22 +0000
Message-ID: <590999.patch.83af4581f29f@nixpkgs.nixlore.dev>
In-Reply-To: <590999@nixpkgs.nixlore.dev>
References: <590999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590999/commits/83af4581f29ff58dc56951b4f7e5b0acc0a03e76
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-rom-manager/package.nix | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/st/steam-rom-manager/package.nix b/pkgs/by-name/st/steam-rom-manager/package.nix
index 60960d43c044..7548387c56c1 100644
--- a/pkgs/by-name/st/steam-rom-manager/package.nix
+++ b/pkgs/by-name/st/steam-rom-manager/package.nix
@@ -4,25 +4,21 @@
   fetchurl,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "steam-rom-manager";
   version = "2.6.3";
 
   src = fetchurl {
-    url = "https://github.com/SteamGridDB/steam-rom-manager/releases/download/v${version}/Steam-ROM-Manager-${version}.AppImage";
+    url = "https://github.com/SteamGridDB/steam-rom-manager/releases/download/v${finalAttrs.version}/Steam-ROM-Manager-${finalAttrs.version}.AppImage";
     sha256 = "sha256-MUuP5q+0rX3NBsZrZVDCdx33/OdFk7+vSM5rGCnGegg=";
   };
 
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -m 444 -D ${appimageContents}/steam-rom-manager.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/steam-rom-manager.desktop \
-        --replace 'Exec=AppRun' 'Exec=steam-rom-manager'
-      cp -r ${appimageContents}/usr/share/icons $out/share
-    '';
+  extraInstallCommands = ''
+    install -m 444 -D ${finalAttrs.contents}/steam-rom-manager.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/steam-rom-manager.desktop \
+      --replace 'Exec=AppRun' 'Exec=steam-rom-manager'
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+  '';
 
   meta = {
     description = "App for managing ROMs in Steam";
@@ -32,4 +28,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "steam-rom-manager";
   };
-}
+})
