From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/44] geogebra{,6}: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:37 +0000
Message-ID: <565437.patch.c647e585bebd@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/c647e585bebde006c7012fddbda13be1d9cbf84f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geogebra/package.nix  | 52 +++++++++++++++------------
 pkgs/by-name/ge/geogebra6/package.nix | 18 +++++++---
 2 files changed, 42 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index 30e47e5149f9..3e38d1055475 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -6,6 +6,7 @@
   libxxf86vm,
   jre,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
   unzip,
   language ? "en_US",
@@ -19,24 +20,6 @@ let
     hash = "sha256-Vd7Wteya04JJT4WNirXe8O1sfVKUgc0hKGOy7d47Xgc=";
   };
 
-  desktopItem = makeDesktopItem {
-    name = "geogebra";
-    exec = "geogebra";
-    icon = "geogebra";
-    desktopName = "Geogebra";
-    genericName = "Geogebra";
-    comment = meta.description;
-    categories = [
-      "Education"
-      "Science"
-      "Math"
-    ];
-    mimeTypes = [
-      "application/vnd.geogebra.file"
-      "application/vnd.geogebra.tool"
-    ];
-  };
-
   meta = {
     description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
     longDescription = ''
@@ -68,7 +51,6 @@ let
       version
       meta
       srcIcon
-      desktopItem
       ;
 
     preferLocalBuild = true;
@@ -81,9 +63,34 @@ let
       hash = "sha256-cL4ERKZpE9Y6IdOjvYiX3nIIW3E2qoqkpMyTszvFseM=";
     };
 
-    nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [
+      makeWrapper
+      copyDesktopItems
+    ];
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "geogebra";
+        exec = "geogebra";
+        icon = "geogebra";
+        desktopName = "Geogebra";
+        genericName = "Geogebra";
+        comment = meta.description;
+        categories = [
+          "Education"
+          "Science"
+          "Math"
+        ];
+        mimeTypes = [
+          "application/vnd.geogebra.file"
+          "application/vnd.geogebra.tool"
+        ];
+      })
+    ];
 
     installPhase = ''
+      runHook preInstall
+
       install -D geogebra/* -t "$out/libexec/geogebra/"
 
       # The bundled jogl (required for 3D graphics) links to libxxf86vm, and loads libGL at runtime
@@ -100,11 +107,10 @@ let
         --set GG_PATH "$out/libexec/geogebra" \
         --add-flags "--language=${language}"
 
-      install -Dm644 "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
-
       install -Dm644 "${srcIcon}" \
         "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+
+      runHook postInstall
     '';
   };
 
diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index be112c9dc76d..0bbb98f797eb 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -5,14 +5,14 @@
   fetchurl,
   electron,
   makeWrapper,
+  copyDesktopItems,
   geogebra,
 }:
 let
   pname = "geogebra";
   version = "6-0-794-0";
 
-  srcIcon = geogebra.srcIcon;
-  desktopItem = geogebra.desktopItem;
+  inherit (geogebra) srcIcon desktopItems;
 
   meta = {
     description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
@@ -36,7 +36,12 @@ let
   };
 
   linuxPkg = stdenv.mkDerivation {
-    inherit pname version meta;
+    inherit
+      pname
+      version
+      meta
+      desktopItems
+      ;
 
     src = fetchurl {
       urls = [
@@ -52,6 +57,7 @@ let
     nativeBuildInputs = [
       unzip
       makeWrapper
+      copyDesktopItems
     ];
 
     unpackPhase = ''
@@ -59,16 +65,18 @@ let
     '';
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/libexec/geogebra/ $out/bin
       cp -r GeoGebra-linux-x64/{resources,locales} "$out/"
       makeWrapper ${lib.getBin electron}/bin/electron $out/bin/geogebra \
         --add-flags "$out/resources/app" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-      install -Dm644 "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
 
       install -Dm644 "${srcIcon}" \
         "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+
+      runHook postInstall
     '';
   };
 
