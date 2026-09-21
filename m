From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/44] mrrescue: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:46 +0000
Message-ID: <565437.patch.ceeeea724079@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/ceeeea72407991d197bef767d1bcc4ee8e07f6a1
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrrescue/package.nix | 31 ++++++++++++++++------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index d6d83862ce86..53775567400d 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -7,6 +7,7 @@
   lua5_2_compat,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   strip-nondeterminism,
   zip,
 }:
@@ -17,17 +18,6 @@ let
     url = "http://tangramgames.dk/img/thumb/mrrescue.png";
     sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
   };
-
-  desktopItem = makeDesktopItem {
-    name = "mrrescue";
-    exec = "mrrescue";
-    icon = icon;
-    comment = "Arcade-style fire fighting game";
-    desktopName = "Mr. Rescue";
-    genericName = "mrrescue";
-    categories = [ "Game" ];
-  };
-
 in
 
 stdenv.mkDerivation {
@@ -47,6 +37,19 @@ stdenv.mkDerivation {
     makeWrapper
     strip-nondeterminism
     zip
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "mrrescue";
+      exec = "mrrescue";
+      icon = icon;
+      comment = "Arcade-style fire fighting game";
+      desktopName = "Mr. Rescue";
+      genericName = "mrrescue";
+      categories = [ "Game" ];
+    })
   ];
 
   buildPhase = ''
@@ -57,6 +60,8 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
@@ -65,8 +70,8 @@ stdenv.mkDerivation {
     makeWrapper ${lib.getExe love} $out/bin/mrrescue --add-flags $out/share/games/lovegames/mrrescue.love
 
     chmod +x $out/bin/mrrescue
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+
+    runHook postInstall
   '';
 
   meta = {
