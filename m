From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] ankama-launcher: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:06 +0000
Message-ID: <553377.patch.7819f4187086@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/7819f41870865c078bee497576e41743524faed9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ankama-launcher/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index c0791db9e72e..3b95b608a01d 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -3,7 +3,8 @@
   appimageTools,
   fetchurl,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "ankama-launcher";
   version = "3.14.14";
 
@@ -16,18 +17,12 @@ let
     hash = "sha256-9w1ho9DZvDHXQbXjpMY1wnWDwYlMKO1igrJcCahQkVQ=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-
-in
-
-appimageTools.wrapType2 {
-  inherit pname version src;
   extraPkgs = pkgs: [ pkgs.wine ];
 
   extraInstallCommands = ''
-    desktop_file="${appimageContents}/zaap.desktop"
+    desktop_file="${finalAttrs.contents}/zaap.desktop"
 
-    nix_version="${version}"
+    nix_version="${finalAttrs.version}"
     archive_version=$(grep -oP '(?<=X-AppImage-Version=).*' $desktop_file)
 
     if [[ "$archive_version" != "$nix_version"* ]]; then
@@ -41,7 +36,7 @@ appimageTools.wrapType2 {
 
     install -m 444 -D "$desktop_file" $out/share/applications/ankama-launcher.desktop
     sed -i 's/.*Exec.*/Exec=ankama-launcher/' $out/share/applications/ankama-launcher.desktop
-    install -m 444 -D ${appimageContents}/zaap.png $out/share/icons/hicolor/256x256/apps/zaap.png
+    install -m 444 -D ${finalAttrs.contents}/zaap.png $out/share/icons/hicolor/256x256/apps/zaap.png
   '';
 
   meta = {
@@ -56,4 +51,4 @@ appimageTools.wrapType2 {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
