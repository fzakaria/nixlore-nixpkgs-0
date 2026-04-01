From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsie: 4.16.3 -> 5.0.0
Date: Wed, 01 Apr 2026 16:03:10 +0000
Message-ID: <505729.patch.10ffcde700da@nixpkgs.nixlore.dev>
In-Reply-To: <505729@nixpkgs.nixlore.dev>
References: <505729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505729/commits/10ffcde700da4c116a548d800e04c23101230f81
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsie/package.nix | 43 ++++++-----------------------
 1 file changed, 8 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
index 2e1bc381e9dc..7f2a6f1d8cdc 100644
--- a/pkgs/by-name/wh/whatsie/package.nix
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -2,65 +2,38 @@
   fetchFromGitHub,
   lib,
   stdenv,
-  makeDesktopItem,
-  copyDesktopItems,
+  cmake,
   libx11,
   libxcb,
-  qt5,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsie";
-  version = "4.16.3";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "keshavbhatt";
     repo = "whatsie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F6hQY3Br0iFDYkghBgRAyzLW6QhhG8UHOgkEgDjeQLg=";
+    hash = "sha256-GVXwZZFfPqAmBrP95zleHc2PpMMBj/8xZdW4JpFdYVs=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "whatsie";
-      desktopName = "Whatsie";
-      icon = "whatsie";
-      exec = "whatsie";
-      comment = finalAttrs.meta.description;
-    })
-  ];
-
   buildInputs = [
     libx11
     libxcb
-    qt5.qtwebengine
+    qt6.qtwebengine
   ];
 
   nativeBuildInputs = [
-    copyDesktopItems
-    qt5.wrapQtAppsHook
-    qt5.qmake
+    cmake
+    qt6.wrapQtAppsHook
   ];
 
-  strictDeps = false;
+  strictDeps = true;
 
   enableParallelBuilding = true;
 
-  preBuild = ''
-    export QT_WEBENGINE_ICU_DATA_DIR=${qt5.qtwebengine.out}/resources
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 whatsie -t $out/bin
-    install -Dm644 $src/snap/gui/icon.svg $out/share/icons/hicolor/scalable/apps/whatsie.svg
-
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "https://github.com/keshavbhatt/whatsie";
     description = "Feature rich WhatsApp Client for Desktop Linux";
