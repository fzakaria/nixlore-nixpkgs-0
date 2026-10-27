From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beyond-all-reason: use finalAttrs
Date: Tue, 27 Oct 2026 17:31:10 +0000
Message-ID: <579723.patch.11e49b3ed33b@nixpkgs.nixlore.dev>
In-Reply-To: <579723@nixpkgs.nixlore.dev>
References: <579723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579723/commits/11e49b3ed33b3de7b4f7d1af2818964ee26b3d41
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/be/beyond-all-reason/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
index 380da7ac703e..07d9c8db74c6 100644
--- a/pkgs/by-name/be/beyond-all-reason/package.nix
+++ b/pkgs/by-name/be/beyond-all-reason/package.nix
@@ -4,24 +4,20 @@
   appimageTools,
   openal,
 }:
-let
-  version = "1.2988.0";
+appimageTools.wrapType2 (finalAttrs: {
   pname = "beyond-all-reason";
+  version = "1.2988.0";
 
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
@@ -30,7 +26,7 @@ appimageTools.wrapType2 {
   meta = {
     homepage = "https://www.beyondallreason.info/";
     downloadPage = "https://www.beyondallreason.info/download";
-    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/tag/v${version}";
+    changelog = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/tag/v${finalAttrs.version}";
     description = "Free Real Time Strategy Game with a grand scale and full physical simulation in a sci-fi setting";
     license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
@@ -38,4 +34,4 @@ appimageTools.wrapType2 {
       kiyotoko
     ];
   };
-}
+})
