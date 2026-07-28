From: "sophiebsw" <sophiebsw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archon-lite: use finalAttrs pattern
Date: Tue, 28 Jul 2026 15:42:09 +0000
Message-ID: <546735.patch.1f515593b089@nixpkgs.nixlore.dev>
In-Reply-To: <546735@nixpkgs.nixlore.dev>
References: <546735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546735/commits/1f515593b0896884c5d44be7f2375ea8749c5e2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa5d765aeefe3e1efca06dcf633cda7e6675faee)
---
 pkgs/by-name/ar/archon-lite/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
index adc73facd7ad..dd6fd2be7d03 100644
--- a/pkgs/by-name/ar/archon-lite/package.nix
+++ b/pkgs/by-name/ar/archon-lite/package.nix
@@ -4,26 +4,23 @@
   fetchurl,
   nix-update-script,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "archon-lite";
   version = "9.4.36";
+
   src = fetchurl {
-    url = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/download/v${version}/archon-lite-v${version}.AppImage";
+    url = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/download/v${finalAttrs.version}/archon-lite-v${finalAttrs.version}.AppImage";
     hash = "sha256-th48nSDIi2iugtiqjgkI7/QZtBq+BRQjRs1pKweDArI=";
   };
 
-  extracted = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
     mkdir -p $out/share/applications
     mkdir -p $out/share/icons/hicolor/512x512/apps
-    cp -r ${extracted}/usr/share/icons/hicolor/512x512/apps/'Archon App Lite.png' $out/share/icons/hicolor/512x512/apps/archon-lite.png
+    cp -r ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/'Archon App Lite.png' $out/share/icons/hicolor/512x512/apps/archon-lite.png
     chmod -R +w $out/share/
     test ! -e $out/share/icons/hicolor/0x0 # check for regression of https://github.com/electron-userland/electron-builder/issues/5294
-    cp ${extracted}/'Archon App Lite.desktop' $out/share/applications/archon-lite.desktop
+    cp ${finalAttrs.contents}/'Archon App Lite.desktop' $out/share/applications/archon-lite.desktop
     substituteInPlace $out/share/applications/archon-lite.desktop \
       --replace-fail "Exec=AppRun --no-sandbox" "Exec=archon-lite" \
       --replace-fail "Icon=Archon App Lite" "Icon=archon-lite"
@@ -34,7 +31,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Application for uploading MMORPG combat logs";
     homepage = "https://www.archon.gg/download";
-    downloadPage = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/tag/v${version}";
+    downloadPage = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.unfree; # no license listed
     mainProgram = "archon-lite";
     platforms = lib.platforms.linux;
@@ -44,4 +41,4 @@ appimageTools.wrapType2 {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
