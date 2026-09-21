From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/44] tracecompass: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:57 +0000
Message-ID: <565437.patch.c321197d8e25@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/c321197d8e25d36e1f35a4c6eed0eba716d308e6
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracecompass/package.nix | 32 ++++++++++++------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index fdb6b183ea79..2bbe5be43a0d 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -17,6 +17,7 @@
   makeWrapper,
   imagemagick,
   shared-mime-info,
+  copyDesktopItems,
   stdenv,
   testers,
   webkitgtk_4_1,
@@ -28,18 +29,6 @@ let
   version = "11.2.0";
   buildId = "20251212-2003";
   archiveName = "trace-compass-${version}-${buildId}-linux.gtk.x86_64.tar.gz";
-
-  desktopItem = makeDesktopItem {
-    name = "tracecompass";
-    exec = "tracecompass";
-    icon = "tracecompass";
-    comment = "Trace Compass";
-    desktopName = "Trace Compass";
-    categories = [
-      "Development"
-      "Profiling"
-    ];
-  };
 in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "tracecompass";
@@ -60,6 +49,21 @@ stdenv.mkDerivation (finalAttrs: rec {
   nativeBuildInputs = [
     makeWrapper
     imagemagick
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tracecompass";
+      exec = "tracecompass";
+      icon = "tracecompass";
+      comment = "Trace Compass";
+      desktopName = "Trace Compass";
+      categories = [
+        "Development"
+        "Profiling"
+      ];
+    })
   ];
 
   postPatch = ''
@@ -111,10 +115,6 @@ stdenv.mkDerivation (finalAttrs: rec {
          set -- -configuration "$HOME/.tracecompass/${version}/configuration" "$@"
        fi'
 
-
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications
-
     for size in 16 24 32 48 64 128 256; do
       dir="$out/share/icons/hicolor/''${size}x''${size}/apps"
       mkdir -p "$dir"
