From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_viking:_1.10_=E2=86=92_1.11?=
Date: Sun, 11 Jan 2026 11:20:30 +0000
Message-ID: <478993.patch.6b02cc6f3997@nixpkgs.nixlore.dev>
In-Reply-To: <478993@nixpkgs.nixlore.dev>
References: <478993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478993/commits/6b02cc6f3997966d32fc9b944092a65d67fe7060
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viking/package.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vi/viking/package.nix b/pkgs/by-name/vi/viking/package.nix
index be02ff45ee77..e21d229c30f0 100644
--- a/pkgs/by-name/vi/viking/package.nix
+++ b/pkgs/by-name/vi/viking/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   desktopToDarwinBundle,
   docbook_xml_dtd_45,
   docbook_xsl,
@@ -11,11 +10,13 @@
   libxslt,
   pkg-config,
   wrapGAppsHook3,
+  xxd,
   yelp-tools,
   curl,
   gdk-pixbuf,
   gtk3,
   json-glib,
+  libnova,
   libxml2,
   gpsbabel,
   withGeoClue ? true,
@@ -34,25 +35,18 @@
   liboauth,
   withRealtimeGPSTracking ? (!stdenv.hostPlatform.isDarwin),
   gpsd,
+  xz,
 }:
 
 stdenv.mkDerivation rec {
   pname = "viking";
-  version = "1.10";
+  version = "1.11";
 
   src = fetchurl {
     url = "mirror://sourceforge/viking/viking-${version}.tar.bz2";
-    sha256 = "sha256-lFXIlfmLwT3iS9ayNM0PHV7NwbBotMvG62ZE9hJuRaw=";
+    hash = "sha256-/iHVwRHvIId9HNlbGkvDT6rp3ToXuskj9BjhJxo8/JE=";
   };
 
-  patches = [
-    # Fix check_md5_hash.sh on macOS
-    (fetchpatch {
-      url = "https://github.com/viking-gps/viking/pull/184/commits/b0e110a3cfefea0f1874669525eb3a220dd29f9f.patch";
-      hash = "sha256-HdkcZMV570SXOQMIZZAti2HT0gIdF/EwQCVXBaOwpqs=";
-    })
-  ];
-
   nativeBuildInputs = [
     docbook_xml_dtd_45
     docbook_xsl
@@ -61,6 +55,7 @@ stdenv.mkDerivation rec {
     libxslt
     pkg-config
     wrapGAppsHook3
+    xxd
     yelp-tools
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
@@ -70,7 +65,9 @@ stdenv.mkDerivation rec {
     gdk-pixbuf
     gtk3
     json-glib
+    libnova
     libxml2
+    xz # liblzma
   ]
   ++ lib.optional withGeoClue geoclue2
   ++ lib.optional withGeoTag gexiv2
@@ -92,8 +89,6 @@ stdenv.mkDerivation rec {
     (lib.enableFeature withRealtimeGPSTracking "realtime-gps-tracking")
   ];
 
-  hardeningDisable = [ "format" ];
-
   doCheck = true;
 
   preFixup = ''
