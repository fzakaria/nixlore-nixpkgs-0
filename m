From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/44] apache-directory-studio: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:31 +0000
Message-ID: <565437.patch.e2d7016ba0c3@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/e2d7016ba0c3901c21100422c2b11048e32a5a46
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/apache-directory-studio/package.nix    | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ap/apache-directory-studio/package.nix b/pkgs/by-name/ap/apache-directory-studio/package.nix
index ab19595bfce3..b54215ae2393 100644
--- a/pkgs/by-name/ap/apache-directory-studio/package.nix
+++ b/pkgs/by-name/ap/apache-directory-studio/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   autoPatchelfHook,
   makeDesktopItem,
+  copyDesktopItems,
   glib,
   libsecret,
   webkitgtk_4_1,
@@ -26,18 +27,20 @@ stdenv.mkDerivation (finalAttrs: {
     else
       throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
-  desktopItem = makeDesktopItem {
-    name = "apache-directory-studio";
-    exec = "ApacheDirectoryStudio";
-    icon = "apache-directory-studio";
-    comment = "Eclipse-based LDAP browser and directory client";
-    desktopName = "Apache Directory Studio";
-    genericName = "Apache Directory Studio";
-    categories = [
-      "Java"
-      "Network"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "apache-directory-studio";
+      exec = "ApacheDirectoryStudio";
+      icon = "apache-directory-studio";
+      comment = "Eclipse-based LDAP browser and directory client";
+      desktopName = "Apache Directory Studio";
+      genericName = "Apache Directory Studio";
+      categories = [
+        "Java"
+        "Network"
+      ];
+    })
+  ];
 
   buildInputs = [
     glib
@@ -47,9 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     autoPatchelfHook
     imagemagick
+    copyDesktopItems
   ];
 
   installPhase = ''
+    runHook preInstall
+
     dest="$out/libexec/ApacheDirectoryStudio"
     mkdir -p "$dest"
     cp -r . "$dest"
@@ -74,7 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
         --run "mkdir -p /tmp/SWT-GDBusServer"
     mkdir -p $out/share/icons/hicolor/48x48/apps
     magick icon.xpm $out/share/icons/hicolor/48x48/apps/apache-directory-studio.png
-    install -D -t "$out/share/applications" ${finalAttrs.desktopItem}/share/applications/*
+
+    runHook postInstall
   '';
 
   meta = {
