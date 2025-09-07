From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: refactor to use darwin.installBinaryPackage (wire-desktop)
Date: Sun, 07 Sep 2025 11:32:45 +0000
Message-ID: <440894.patch.b457fc83db25@nixpkgs.nixlore.dev>
In-Reply-To: <440894@nixpkgs.nixlore.dev>
References: <440894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440894/commits/b457fc83db2525396501db3c2c0671ccc4a2a982
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/package.nix | 51 ++++--------------------
 1 file changed, 8 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index d7092b4afeca..dd831b57e40b 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -4,26 +4,20 @@
   fetchurl,
   makeDesktopItem,
   makeWrapper,
-  stdenv,
+  stdenvNoCC,
   lib,
   udev,
   buildPackages,
-  cpio,
-  xar,
   libdbusmenu,
   alsa-lib,
   libgbm,
   nss,
   nspr,
   systemd,
+  darwin,
 }:
 
 let
-
-  inherit (stdenv.hostPlatform) system;
-
-  throwSystem = throw "Unsupported system: ${system}";
-
   pname = "wire-desktop";
 
   versions = builtins.fromJSON (builtins.readFile ./versions.json);
@@ -79,7 +73,7 @@ let
     supportedFeatures = [ "commit" ];
   };
 
-  linux = stdenv.mkDerivation rec {
+  linux = stdenvNoCC.mkDerivation rec {
     inherit
       pname
       version
@@ -89,7 +83,7 @@ let
 
     src = fetchurl {
       url = "https://wire-app.wire.com/linux/debian/pool/main/Wire-${version}_amd64.deb";
-      inherit hash;
+      hash = "sha256-BbY+7fGAWW5CR/z4GeoBl5aOewCRuWzQjpQX4x1rzls=";
     };
 
     desktopItem = makeDesktopItem {
@@ -159,7 +153,7 @@ let
     '';
   };
 
-  darwin = stdenv.mkDerivation {
+  darwin' = darwin.installBinaryPackage rec {
     inherit
       pname
       version
@@ -169,40 +163,11 @@ let
 
     src = fetchurl {
       url = "https://github.com/wireapp/wire-desktop/releases/download/macos%2F${version}/Wire.pkg";
-      inherit hash;
+      hash = "sha256-k6CIqHt67AFL70zdK0/91aQcpbb00OIggk5TF7y1IOY=";
     };
 
-    buildInputs = [
-      cpio
-      xar
-    ];
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      xar -xf $src
-      cd com.wearezeta.zclient.mac.pkg
-
-      runHook postUnpack
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-
-      cat Payload | gunzip -dc | cpio -i
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/Applications
-      cp -r Wire.app $out/Applications
-
-      runHook postInstall
-    '';
+    appName = "Wire.app";
   };
 
 in
-if stdenv.hostPlatform.isDarwin then darwin else linux
+if stdenvNoCC.hostPlatform.isDarwin then darwin' else linux
