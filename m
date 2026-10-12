From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] xpdf: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:23 +0000
Message-ID: <573090.patch.4d75dd5bd660@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/4d75dd5bd6609454a5d2254b750c26116e51b755
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/default.nix | 34 +++++++++++++++----------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index 6b1cab8958d4..b9d25028c529 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -7,6 +7,7 @@
   fetchzip,
   cmake,
   makeDesktopItem,
+  copyDesktopItems,
   zlib,
   libpng,
   cups ? null,
@@ -20,14 +21,14 @@ assert enableGUI -> qtbase != null && qtsvg != null && freetype != null;
 assert enablePDFtoPPM -> freetype != null;
 assert enablePrinting -> cups != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xpdf";
   version = "4.06";
 
   src = fetchzip {
     urls = [
-      "https://dl.xpdfreader.com/xpdf-${version}.tar.gz"
-      "https://dl.xpdfreader.com/old/xpdf-${version}.tar.gz"
+      "https://dl.xpdfreader.com/xpdf-${finalAttrs.version}.tar.gz"
+      "https://dl.xpdfreader.com/old/xpdf-${finalAttrs.version}.tar.gz"
     ];
     hash = "sha256-n8Qeb1OKELzkjK+wqWlKbjt2XVX/+6hfbbFvw3EzS1w=";
   };
@@ -40,7 +41,11 @@ stdenv.mkDerivation rec {
         'cmake_minimum_required(VERSION 2.8.12)' 'cmake_minimum_required(VERSION 3.1.0)'
   '';
 
-  nativeBuildInputs = [ cmake ] ++ lib.optional enableGUI wrapQtAppsHook;
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+  ]
+  ++ lib.optional enableGUI wrapQtAppsHook;
 
   cmakeFlags = [
     "-DSYSTEM_XPDFRC=/etc/xpdfrc"
@@ -57,17 +62,18 @@ stdenv.mkDerivation rec {
   ++ lib.optional enablePrinting cups
   ++ lib.optional enablePDFtoPPM freetype;
 
-  desktopItem = makeDesktopItem {
-    name = "xpdf";
-    desktopName = "Xpdf";
-    comment = "Views Adobe PDF files";
-    icon = "xpdf";
-    exec = "xpdf %f";
-    categories = [ "Office" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "xpdf";
+      desktopName = "Xpdf";
+      comment = "Views Adobe PDF files";
+      icon = "xpdf";
+      exec = "xpdf %f";
+      categories = [ "Office" ];
+    })
+  ];
 
   postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    install -Dm644 ${desktopItem}/share/applications/xpdf.desktop -t $out/share/applications
     install -Dm644 $src/xpdf-qt/xpdf-icon.svg $out/share/pixmaps/xpdf.svg
   '';
 
@@ -94,4 +100,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ sikmir ];
   };
-}
+})
