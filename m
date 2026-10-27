From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankama-launcher: use finalAttrs
Date: Tue, 27 Oct 2026 17:35:19 +0000
Message-ID: <579729.patch.bb9675f47e97@nixpkgs.nixlore.dev>
In-Reply-To: <579729@nixpkgs.nixlore.dev>
References: <579729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579729/commits/bb9675f47e97952953a20f475af3375cbdf8a246
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/an/ankama-launcher/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index 5b6e0d5aefce..753b874c2de7 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -3,7 +3,7 @@
   appimageTools,
   fetchurl,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "ankama-launcher";
   version = "3.15.5";
 
@@ -16,18 +16,12 @@ let
     hash = "sha256-6q0kAFXtrnud8rvxN6o6mIiwklzjZYAopf1MlS3ODbU=";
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
@@ -41,7 +35,7 @@ appimageTools.wrapType2 {
 
     install -m 444 -D "$desktop_file" $out/share/applications/ankama-launcher.desktop
     sed -i 's/.*Exec.*/Exec=ankama-launcher/' $out/share/applications/ankama-launcher.desktop
-    install -m 444 -D ${appimageContents}/zaap.png $out/share/icons/hicolor/256x256/apps/zaap.png
+    install -m 444 -D ${finalAttrs.contents}/zaap.png $out/share/icons/hicolor/256x256/apps/zaap.png
   '';
 
   meta = {
@@ -56,4 +50,4 @@ appimageTools.wrapType2 {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
