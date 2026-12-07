From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darktable: remove all unused deps
Date: Mon, 07 Dec 2026 01:33:14 +0000
Message-ID: <598544.patch.cf7409dcbc36@nixpkgs.nixlore.dev>
In-Reply-To: <598544@nixpkgs.nixlore.dev>
References: <598544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598544/commits/cf7409dcbc369e7de3016b2a23d57dd2db232385
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use system libraw, so it reflects all changes to nixpkgs' libraw
packaging

Switches to explicitly using libjpeg_turbo, since I feel that using the
`libjpeg` bare alias is an anti-pattern
---
 pkgs/by-name/da/darktable/package.nix | 52 ++++-----------------------
 1 file changed, 6 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index b67c0f99fe59..ffca73acc92c 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -13,17 +13,12 @@
   perl,
   pkg-config,
   wrapGAppsHook3,
-  saxon,
 
   # buildInputs
   SDL2,
-  adwaita-icon-theme,
-  alsa-lib,
-  cairo,
   curl,
   exiv2,
   glib,
-  glib-networking,
   gmic,
   graphicsmagick,
   gtk3,
@@ -33,35 +28,25 @@
   json-glib,
   lcms2,
   lensfun,
-  lerc,
-  libaom,
   libarchive,
   libavif,
-  libdatrie,
-  libepoxy,
-  libexif,
-  libgcrypt,
-  libgpg-error,
   libgphoto2,
   libheif,
-  libjpeg,
+  libjpeg_turbo,
   libjxl,
   libpng,
+  libraw,
   librsvg,
   libsecret,
-  libsysprof-capture,
-  libthai,
   libtiff,
   libwebp,
   libxml2,
   libxslt,
   lua5_4,
   onnxruntime,
-  util-linux,
   openexr,
   openjpeg,
   osm-gps-map,
-  pcre2,
   portmidi,
   potrace,
   pugixml,
@@ -69,12 +54,7 @@
   # Linux only
   colord,
   colord-gtk,
-  libselinux,
   libsepol,
-  libx11,
-  libxdmcp,
-  libxkbcommon,
-  libxtst,
   ocl-icd,
   # Darwin only
   gtk-mac-integration,
@@ -104,17 +84,13 @@ stdenv.mkDerivation rec {
     perl
     pkg-config
     wrapGAppsHook3
-    saxon # Use Saxon instead of libxslt to fix XSLT generate-id() consistency issues
   ];
 
   buildInputs = [
     SDL2
-    adwaita-icon-theme
-    cairo
     curl
     exiv2
     glib
-    glib-networking
     gmic
     graphicsmagick
     gtk3
@@ -124,23 +100,16 @@ stdenv.mkDerivation rec {
     json-glib
     lcms2
     lensfun
-    lerc
-    libaom
+    libarchive
     libavif
-    libdatrie
-    libepoxy
-    libexif
-    libgcrypt
-    libgpg-error
     libgphoto2
     libheif
-    libjpeg
+    libjpeg_turbo
     libjxl
     libpng
+    libraw
     librsvg
     libsecret
-    libsysprof-capture
-    libthai
     libtiff
     libwebp
     libxml2
@@ -148,28 +117,18 @@ stdenv.mkDerivation rec {
     openexr
     openjpeg
     osm-gps-map
-    pcre2
     portmidi
     potrace
     pugixml-shared
     sqlite
   ]
   ++ lib.optionals withAi [
-    libarchive
     onnxruntime
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
     colord
     colord-gtk
-    libselinux
     libsepol
-    libx11
-    libxdmcp
-    libxkbcommon
-    libxtst
-    ocl-icd
-    util-linux
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
@@ -179,6 +138,7 @@ stdenv.mkDerivation rec {
     "-DBINARY_PACKAGE_BUILD=1"
     "-DBUILD_USERMANUAL=False"
     "-DRAWSPEED_MARCH=-mtune=generic"
+    (lib.cmakeBool "DONT_USE_INTERNAL_LIBRAW" true)
   ]
   ++ lib.optionals withAi [
     (lib.cmakeBool "USE_AI" true)
