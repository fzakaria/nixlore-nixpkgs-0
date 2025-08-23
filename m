From: "Tobi Oloke" <tobzdaman619@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediasynclite 0.4.2 -> cleanup
Date: Sat, 23 Aug 2025 15:40:11 +0000
Message-ID: <436222.patch.e4e17465af6c@nixpkgs.nixlore.dev>
In-Reply-To: <436222@nixpkgs.nixlore.dev>
References: <436222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436222/commits/e4e17465af6cba34779a6375791f38834f8b7e75
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting

Update pkgs/by-name/me/mediasynclite/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/me/mediasynclite/package.nix | 35 +++++++++++++++++++++--
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
index 2b532d229220..6e39f1364d90 100644
--- a/pkgs/by-name/me/mediasynclite/package.nix
+++ b/pkgs/by-name/me/mediasynclite/package.nix
@@ -5,6 +5,8 @@
   gtk3,
   glib,
   gsettings-desktop-schemas,
+  copyDesktopItems,
+  makeDesktopItem,
   pkg-config,
   curl,
   openssl,
@@ -25,10 +27,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
-    glib
-    gtk3
     openssl
     jansson
+    gtk3
+    glib
   ];
 
   strictDeps = true;
@@ -37,14 +39,41 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     pkg-config
     wrapGAppsHook3
+    copyDesktopItems
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  preInstall = ''
+    mkdir -p $out/share/icons
+    cp -rv share/* $out/share
+    cp -v share/ui/icon.png $out/share/icons
+  '';
+
   postPatch = ''
-    substitute ./src/ibmsl.c ./src/ibmsl.c --subst-var out
+    substituteInPlace src/ibmsl.c --replace-fail "share/ui" "$out/share/ui"
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = lib.toLower pname;
+      desktopName = "iBroadcast Mediasynclite";
+      comment = meta.description;
+      exec = "mediasynclite";
+      keywords = [
+        "iBroadcast"
+        "mediasynclite"
+      ];
+      categories = [
+        "GTK"
+        "Music"
+      ];
+      terminal = false;
+      type = "Application";
+      icon = "mediasynclite";
+    })
+  ];
+
   meta = with lib; {
     description = "Linux-native graphical uploader for iBroadcast";
     downloadPage = "https://github.com/tobz619/MediaSyncLiteLinuxNix";
