From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/37] gpsbabel: remove map preview to avoid qtwebengine dep
Date: Wed, 14 Jan 2026 23:21:25 +0000
Message-ID: <480196.patch.a9b6cc5d7c8c@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/a9b6cc5d7c8cc2b0b5ada92afa7d6fb4c7fcfb1f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpsbabel/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gp/gpsbabel/package.nix b/pkgs/by-name/gp/gpsbabel/package.nix
index e2695b1a155f..ededbc422855 100644
--- a/pkgs/by-name/gp/gpsbabel/package.nix
+++ b/pkgs/by-name/gp/gpsbabel/package.nix
@@ -9,7 +9,6 @@
   shapelib,
   zlib,
   withGUI ? false,
-  withMapPreview ? (!stdenv.hostPlatform.isDarwin),
   withDoc ? false,
   docbook_xml_dtd_45,
   docbook_xsl,
@@ -73,8 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     shapelib
     zlib
   ]
-  ++ lib.optional withGUI libsForQt5.qtserialport
-  ++ lib.optional (withGUI && withMapPreview) libsForQt5.qtwebengine;
+  ++ lib.optional withGUI libsForQt5.qtserialport;
 
   nativeCheckInputs = [
     libxml2
@@ -90,8 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     "WITH_SHAPELIB=pkgconfig"
     "WITH_ZLIB=pkgconfig"
   ]
-  ++ lib.optionals (withGUI && !withMapPreview) [
-    "CONFIG+=disable-mappreview"
+  ++ lib.optionals withGUI [
+    "CONFIG+=disable-mappreview" # would require qt5 webengine
   ];
 
   makeFlags =
