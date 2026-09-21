From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/44] goldencheetah: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:27 +0000
Message-ID: <565437.patch.7bab3e958966@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/7bab3e958966a2516ba0ece4b20073cfb44248d8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golden-cheetah/package.nix | 26 ++++++++++++----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/go/golden-cheetah/package.nix b/pkgs/by-name/go/golden-cheetah/package.nix
index f3e4cc1b0bfa..277e5a8c0640 100644
--- a/pkgs/by-name/go/golden-cheetah/package.nix
+++ b/pkgs/by-name/go/golden-cheetah/package.nix
@@ -11,19 +11,9 @@
   flex,
   zlib,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    name = "goldencheetah";
-    exec = "GoldenCheetah";
-    icon = "goldencheetah";
-    desktopName = "GoldenCheetah";
-    genericName = "GoldenCheetah";
-    comment = "Performance software for cyclists, runners and triathletes";
-    categories = [ "Utility" ];
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "golden-cheetah";
   version = "3.8";
@@ -57,12 +47,25 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     bison
     flex
+    copyDesktopItems
   ]
   ++ (with qt6; [
     qmake
     wrapQtAppsHook
   ]);
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "goldencheetah";
+      exec = "GoldenCheetah";
+      icon = "goldencheetah";
+      desktopName = "GoldenCheetah";
+      genericName = "GoldenCheetah";
+      comment = "Performance software for cyclists, runners and triathletes";
+      categories = [ "Utility" ];
+    })
+  ];
+
   patches = [
     # allow building with bison 3.7
     # Included in https://github.com/GoldenCheetah/GoldenCheetah/pull/3590,
@@ -99,7 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
 
         mkdir -p $out/bin
         cp src/GoldenCheetah $out/bin
-        install -Dm644 "${desktopItem}/share/applications/"* -t $out/share/applications/
         install -Dm644 src/Resources/images/gc.png $out/share/icons/hicolor/512x512/apps/goldencheetah.png
 
         runHook postInstall
