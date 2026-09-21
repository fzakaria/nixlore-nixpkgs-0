From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/44] duckmarines: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:45 +0000
Message-ID: <565437.patch.6c4f72e3b273@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/6c4f72e3b273b1b9bc90cd5e688a7e3673828f8a
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckmarines/package.nix | 26 ++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index 6dc33196c296..fccf54c8e8cb 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -7,6 +7,7 @@
   lua5_2_compat,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   strip-nondeterminism,
   zip,
 }:
@@ -23,15 +24,17 @@ stdenv.mkDerivation rec {
     sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
   };
 
-  desktopItem = makeDesktopItem {
-    name = "duckmarines";
-    exec = "duckmarines";
-    icon = icon;
-    comment = "Duck-themed action puzzle video game";
-    desktopName = "Duck Marines";
-    genericName = "duckmarines";
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "duckmarines";
+      exec = "duckmarines";
+      icon = icon;
+      comment = "Duck-themed action puzzle video game";
+      desktopName = "Duck Marines";
+      genericName = "duckmarines";
+      categories = [ "Game" ];
+    })
+  ];
 
   src = fetchFromGitHub {
     owner = "SimonLarsen";
@@ -49,6 +52,7 @@ stdenv.mkDerivation rec {
     makeWrapper
     strip-nondeterminism
     zip
+    copyDesktopItems
   ];
   buildInputs = [
     lua
@@ -63,6 +67,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
@@ -71,8 +76,7 @@ stdenv.mkDerivation rec {
     makeWrapper ${lib.getExe love} $out/bin/duckmarines --add-flags $out/share/games/lovegames/duckmarines.love
 
     chmod +x $out/bin/duckmarines
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+    runHook postInstall
   '';
 
   meta = {
