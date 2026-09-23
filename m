From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] samplebrain: actually install desktop file
Date: Wed, 23 Sep 2026 12:20:32 +0000
Message-ID: <566170.patch.61b22dea89e1@nixpkgs.nixlore.dev>
In-Reply-To: <566170@nixpkgs.nixlore.dev>
References: <566170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566170/commits/61b22dea89e136f6bdab4eac63e42843cd2dff7b
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samplebrain/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sa/samplebrain/package.nix b/pkgs/by-name/sa/samplebrain/package.nix
index 33a1313bb545..ab185529c287 100644
--- a/pkgs/by-name/sa/samplebrain/package.nix
+++ b/pkgs/by-name/sa/samplebrain/package.nix
@@ -7,6 +7,7 @@
   liblo,
   libsndfile,
   makeDesktopItem,
+  copyDesktopItems,
   portaudio,
   libsForQt5,
 }:
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = with libsForQt5; [
     qmake
     wrapQtAppsHook
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -43,15 +45,17 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtbase
   ];
 
-  desktopItem = makeDesktopItem {
-    type = "Application";
-    desktopName = "samplebrain";
-    name = "samplebrain";
-    comment = "A sample masher designed by Aphex Twin";
-    exec = "samplebrain";
-    icon = "samplebrain";
-    categories = [ "Audio" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      desktopName = "samplebrain";
+      name = "samplebrain";
+      comment = "A sample masher designed by Aphex Twin";
+      exec = "samplebrain";
+      icon = "samplebrain";
+      categories = [ "Audio" ];
+    })
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
