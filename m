From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/44] outfox: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:51 +0000
Message-ID: <565437.patch.2975576dca00@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/2975576dca0038a7f96eb283905b720467bf7725
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outfox/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ou/outfox/package.nix b/pkgs/by-name/ou/outfox/package.nix
index 87e594575d35..48d53d22322d 100644
--- a/pkgs/by-name/ou/outfox/package.nix
+++ b/pkgs/by-name/ou/outfox/package.nix
@@ -9,11 +9,12 @@
   libglvnd,
   libpulseaudio,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
   openldap,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "outfox";
   version = "0.5.0-pre043";
 
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -44,24 +46,27 @@ stdenv.mkDerivation rec {
     openldap
   ];
 
-  desktop = makeDesktopItem {
-    name = "project-outfox";
-    desktopName = "Project OutFox";
-    genericName = "Rhythm game engine";
-    exec = "OutFox";
-    tryExec = "OutFox";
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "project-outfox";
+      desktopName = "Project OutFox";
+      genericName = "Rhythm game engine";
+      exec = "OutFox";
+      tryExec = "OutFox";
+      categories = [ "Game" ];
+    })
+  ];
 
   patchPhase = ''
     find ./Appearance -type f -executable -exec chmod -x {} \;
   '';
 
   installPhase = ''
-    mkdir -p $out/bin $out/share/OutFox $out/share/applications
+    runHook preInstall
+    mkdir -p $out/bin $out/share/OutFox
     cp -r ./. $out/share/OutFox
-    ln -s ${desktop}/share/applications/project-outfox.desktop $out/share/applications/project-outfox.desktop
     makeWrapper $out/share/OutFox/OutFox $out/bin/OutFox --argv0
+    runHook postInstall
   '';
 
   meta = {
