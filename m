From: "heiterefahne" <jlenherr3@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade inav-configurator to version 9.0.0
Date: Thu, 22 Jan 2026 19:48:26 +0000
Message-ID: <482784.patch.242e8d3fcabe@nixpkgs.nixlore.dev>
In-Reply-To: <482784@nixpkgs.nixlore.dev>
References: <482784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482784/commits/242e8d3fcabe73261c4f6a35a2a6dc02c75bb939
X-GitHub-Login: heiterefahne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current version of inav-configurator uses unzip and electron instead of tar and nwjs
---
 pkgs/by-name/in/inav-configurator/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
index 60bd05dfb3b9..511aff4d50d9 100644
--- a/pkgs/by-name/in/inav-configurator/package.nix
+++ b/pkgs/by-name/in/inav-configurator/package.nix
@@ -4,19 +4,20 @@
   fetchurl,
   makeDesktopItem,
   copyDesktopItems,
-  nwjs,
+  electron,
   wrapGAppsHook3,
   gsettings-desktop-schemas,
   gtk3,
+  unzip,
 }:
 
 stdenv.mkDerivation rec {
   pname = "inav-configurator";
-  version = "5.1.0";
+  version = "9.0.0";
 
   src = fetchurl {
-    url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
-    sha256 = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
+    url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux_x64_${version}.zip";
+    sha256 = "sha256-n56QE0ZJ2slL0WZbnBl2pEgAUoDMuh467gWt+eRwa9c=";
   };
 
   icon = fetchurl {
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     copyDesktopItems
     wrapGAppsHook3
+    unzip
   ];
 
   buildInputs = [
@@ -34,17 +36,22 @@ stdenv.mkDerivation rec {
     gtk3
   ];
 
+  unpackPhase = ''
+    unzip $src -d source
+    cd source
+  '';
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin \
              $out/opt/${pname}
 
-    cp -r inav-configurator $out/opt/inav-configurator/
+    cp -r INAV\ Configurator-linux-x64/* $out/opt/${pname}/
     install -m 444 -D $icon $out/share/icons/hicolor/128x128/apps/${pname}.png
 
     chmod +x $out/opt/inav-configurator/inav-configurator
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/inav-configurator/inav-configurator
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} --add-flags $out/opt/${pname}/resources/app
 
     runHook postInstall
   '';
