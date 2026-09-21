From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] unigine-heaven: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:25 +0000
Message-ID: <565437.patch.6fd11a57b975@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/6fd11a57b97577ee7ff2fa68776f481d46513626
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unigine-heaven/package.nix | 23 ++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index f423f9a7455c..4b8b6835287d 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -15,6 +15,7 @@
   openal,
   imagemagick,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 let
   version = "4.0";
@@ -27,13 +28,6 @@ let
     else
       throw "Unsupported platform ${stdenv.hostPlatform.system}";
 
-  desktopItem = makeDesktopItem {
-    name = "Heaven";
-    exec = "heaven";
-    genericName = "A GPU Stress test tool from the UNIGINE";
-    icon = "Heaven";
-    desktopName = "Heaven Benchmark";
-  };
 in
 stdenv.mkDerivation {
   pname = "unigine-heaven";
@@ -44,7 +38,19 @@ stdenv.mkDerivation {
     hash = "sha256-UtsuXe3VYh18K/qTa0gsCnzGmzBhYnjvGZUT1JTY45c=";
   };
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Heaven";
+      exec = "heaven";
+      genericName = "A GPU Stress test tool from the UNIGINE";
+      icon = "Heaven";
+      desktopName = "Heaven Benchmark";
+    })
+  ];
+
   installPhase = ''
+    runHook preInstall
+
     sh $src --target $name
 
     mkdir -p $out/lib/unigine/heaven/bin
@@ -71,13 +77,14 @@ stdenv.mkDerivation {
         convert $out/lib/unigine/heaven/data/launcher/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Heaven.png
     done
 
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
+    runHook postInstall
   '';
 
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
     imagemagick
+    copyDesktopItems
   ];
 
   buildInputs = [
