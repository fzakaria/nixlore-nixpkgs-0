From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlights: use finalAttrs in appimageTools
Date: Tue, 17 Nov 2026 22:26:10 +0000
Message-ID: <589661.patch.41d477d6ef28@nixpkgs.nixlore.dev>
In-Reply-To: <589661@nixpkgs.nixlore.dev>
References: <589661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589661/commits/41d477d6ef284c68ffd32a8dba6cc5777df23f30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlights/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index 9aca0ce34c82..467bc5bec645 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -4,20 +4,18 @@
   fetchurl,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "xlights";
   version = "2026.18";
 
   src = fetchurl {
-    url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
+    url = "https://github.com/smeighan/xLights/releases/download/${finalAttrs.version}/xLights-${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-Yq/7iLmpsDz1Fkl0rGm87+NcVZcZ0VezNk5NSlq0IUs=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/xlights.desktop $out/share/applications/xlights.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/xlights.png \
+    install -m 444 -D ${finalAttrs.contents}/xlights.desktop $out/share/applications/xlights.desktop
+    install -m 444 -D ${finalAttrs.contents}/usr/share/icons/hicolor/256x256/apps/xlights.png \
       $out/share/icons/hicolor/256x256/apps/xlights.png
     substituteInPlace $out/share/applications/xlights.desktop \
       --replace-fail 'Exec=xLights' 'Exec=xlights'
@@ -31,4 +29,4 @@ appimageTools.wrapType2 rec {
     platforms = lib.platforms.linux;
     mainProgram = "xlights";
   };
-}
+})
