From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxe-pe: 10.2.0 -> 11.2.0, use copyDesktopItems for desktop entry installation
Date: Tue, 29 Sep 2026 09:05:39 +0000
Message-ID: <568186.patch.340bb21f67fe@nixpkgs.nixlore.dev>
In-Reply-To: <568186@nixpkgs.nixlore.dev>
References: <568186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568186/commits/340bb21f67fed5b8f64aadcaffef21a309a0b801
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxe-pe/package.nix | 42 +++++++++++++++++-------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xx/xxe-pe/package.nix b/pkgs/by-name/xx/xxe-pe/package.nix
index cbcaaa5dfbfe..6ad5a99fb992 100644
--- a/pkgs/by-name/xx/xxe-pe/package.nix
+++ b/pkgs/by-name/xx/xxe-pe/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   openjdk11,
   makeDesktopItem,
+  copyDesktopItems,
   icoutils,
   config,
   acceptLicense ? config.xxe-pe.acceptLicense or false,
@@ -13,24 +14,10 @@
 
 let
   pkg_path = "$out/lib/xxe";
-
-  desktopItem = makeDesktopItem {
-    name = "XMLmind XML Editor Personal Edition";
-    exec = "xxe";
-    icon = "xxe";
-    desktopName = "xxe";
-    genericName = "XML Editor";
-    categories = [
-      "Development"
-      "IDE"
-      "TextEditor"
-      "Java"
-    ];
-  };
 in
 stdenv.mkDerivation rec {
   pname = "xxe-pe";
-  version = "10.2.0";
+  version = "11.2.0";
 
   src =
     assert
@@ -45,22 +32,39 @@ stdenv.mkDerivation rec {
       url = "https://www.xmlmind.com/xmleditor/_download/xxe-perso-${
         builtins.replaceStrings [ "." ] [ "_" ] version
       }.zip";
-      sha256 = "sha256-JZ9nQwMrQL/1HKGwvXoWlnTx55ZK/UYjMJAddCtm0rw=";
+      sha256 = "sha256-5ClhGbwYNg1dcYcd8L5ycchmos1WPzPuY1HmdEc/Gus=";
     };
 
   nativeBuildInputs = [
     unzip
     makeWrapper
     icoutils
+    copyDesktopItems
   ];
 
   dontStrip = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "XMLmind XML Editor Personal Edition";
+      exec = "xxe";
+      icon = "xxe";
+      desktopName = "xxe";
+      genericName = "XML Editor";
+      categories = [
+        "Development"
+        "IDE"
+        "TextEditor"
+        "Java"
+      ];
+    })
+  ];
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "${pkg_path}"
-    mkdir -p "${pkg_path}" "$out/share/applications"
     cp -a * "${pkg_path}"
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
 
     icotool -x "${pkg_path}/bin/icon/xxe.ico"
     ls
@@ -69,6 +73,8 @@ stdenv.mkDerivation rec {
       mkdir -pv "$out/share/icons/hicolor/$res/apps"
       mv "$f" "$out/share/icons/hicolor/$res/apps/xxe.png"
     done;
+
+    runHook postInstall
   '';
 
   postFixup = ''
