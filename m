From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] beyond-all-reason: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:16 +0000
Message-ID: <553377.patch.27d3b82417ee@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/27d3b82417ee1d0aaec8659b1bbe207f16636aca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beyond-all-reason/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
index 380da7ac703e..40d3f8ea0895 100644
--- a/pkgs/by-name/be/beyond-all-reason/package.nix
+++ b/pkgs/by-name/be/beyond-all-reason/package.nix
@@ -4,24 +4,21 @@
   appimageTools,
   openal,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   version = "1.2988.0";
   pname = "beyond-all-reason";
 
   src = fetchurl {
-    url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${version}/Beyond-All-Reason-${version}.AppImage";
+    url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${finalAttrs.version}/Beyond-All-Reason-${finalAttrs.version}.AppImage";
     hash = "sha256-ZJW5BdxxqyrM2TJTO0SBp4BXt3ILyi77EZx73X8hqJE=";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraPkgs = pkgs: [ openal ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/beyond-all-reason.desktop $out/share/applications/beyond-all-reason.desktop
-    install -m 444 -D ${appimageContents}/beyond-all-reason.png \
+    install -m 444 -D ${finalAttrs.contents}/beyond-all-reason.desktop $out/share/applications/beyond-all-reason.desktop
+    install -m 444 -D ${finalAttrs.contents}/beyond-all-reason.png \
       $out/share/icons/hicolor/256x256/apps/beyond-all-reason.png
     substituteInPlace $out/share/applications/beyond-all-reason.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=beyond-all-reason'
@@ -30,7 +27,7 @@ appimageTools.wrapType2 {
   meta = {
     homepage = "https://www.beyondallreason.info/";
     downloadPage = "https://www.beyondallreason.info/download";
-    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/tag/v${version}";
+    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/tag/v${finalAttrs.version}";
     description = "Free Real Time Strategy Game with a grand scale and full physical simulation in a sci-fi setting";
     license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
@@ -38,4 +35,4 @@ appimageTools.wrapType2 {
       kiyotoko
     ];
   };
-}
+})
