From: =?utf-8?q?Filip_Kokosi=C5=84ski?= <filip.kokosinski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonelib-zoom: fix package to work with webkitgtk_4_1; drop broken marker
Date: Sun, 13 Sep 2026 13:05:25 +0000
Message-ID: <562876.patch.428967d2b581@nixpkgs.nixlore.dev>
In-Reply-To: <562876@nixpkgs.nixlore.dev>
References: <562876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562876/commits/428967d2b581ee155ee5d25da002fc1562d26254
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken marker was added by: 899fd8a26cb3974bdd63caed554e47c8858e20f7.
---
 pkgs/by-name/to/tonelib-zoom/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index 0779842bc772..a1dc82ebf3d6 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -13,6 +13,7 @@
   libxrandr,
   libxrender,
   libjack2,
+  webkitgtk_4_1,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     freetype
     libglvnd
-    # webkitgtk_4_0
+    webkitgtk_4_1
   ]
   ++ runtimeDependencies;
 
@@ -52,11 +53,17 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mv usr $out
     substituteInPlace $out/share/applications/ToneLib-Zoom.desktop --replace /usr/ $out/
+
+    # tonelib-zoom expects libwebkit2gtk-4.0.so.37:
+    #   error: auto-patchelf could not satisfy dependency libwebkit2gtk-4.0.so.37
+    #
+    # webkitgtk_4_0 has been deprecated and consequently removed from nixpkgs; this package
+    # works fine with webkitgtk_4_1, though, so patch it to use webkitgtk_4_1 instead
+    mkdir -p $out/lib/
+    ln -s ${webkitgtk_4_1}/lib/libwebkit2gtk-4.1.so.0 $out/lib/libwebkit2gtk-4.0.so.37
   '';
 
   meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
     description = "ToneLib Zoom – change and save all the settings in your Zoom(r) guitar pedal";
     homepage = "https://tonelib.net/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
