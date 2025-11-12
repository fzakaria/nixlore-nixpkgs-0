From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imv: 4.5.0 -> 5.0.0
Date: Wed, 12 Nov 2025 20:33:27 +0000
Message-ID: <461037.patch.424ef1590611@nixpkgs.nixlore.dev>
In-Reply-To: <461037@nixpkgs.nixlore.dev>
References: <461037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461037/commits/424ef15906111d58ec7ae4511a78471c81290d86
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/im/imv/package.nix | 44 +++++++++++++++++----------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 656590150e2b..4f3b9a837e74 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromSourcehut,
-  fetchpatch,
   asciidoc,
   cmocka,
   docbook_xsl,
@@ -10,7 +9,7 @@
   meson,
   ninja,
   pkg-config,
-  icu75,
+  icu,
   pango,
   inih,
   withWindowSystem ? if stdenv.hostPlatform.isLinux then "all" else "x11",
@@ -18,7 +17,9 @@
   libxkbcommon,
   libGLU,
   wayland,
+  wayland-protocols,
   withBackends ? [
+    "farbfeld"
     "libjxl"
     "libtiff"
     "libjpeg"
@@ -26,6 +27,9 @@
     "librsvg"
     "libheif"
     "libnsgif"
+    "libnsbmp"
+    "libwebp"
+    "qoi"
   ],
   libtiff,
   libjpeg_turbo,
@@ -34,6 +38,10 @@
   librsvg,
   libnsgif,
   libheif,
+  libnsbmp,
+  libwebp,
+  qoi,
+  wayland-scanner,
 }:
 
 let
@@ -44,7 +52,11 @@ let
       xorg.libxcb
       xorg.libX11
     ];
-    wayland = [ wayland ];
+    wayland = [
+      wayland
+      wayland-scanner
+      wayland-protocols
+    ];
   };
 
   backends = {
@@ -55,9 +67,12 @@ let
       libheif
       libjxl
       libnsgif
+      libnsbmp
+      libwebp
+      qoi
       ;
+    farbfeld = null; # builtin
     libjpeg = libjpeg_turbo;
-    freeimage = throw "freeimage backend not supported";
   };
 
   backendFlags = map (
@@ -74,7 +89,7 @@ assert builtins.all (
 
 stdenv.mkDerivation rec {
   pname = "imv";
-  version = "4.5.0";
+  version = "5.0.0";
   outputs = [
     "out"
     "man"
@@ -83,8 +98,8 @@ stdenv.mkDerivation rec {
   src = fetchFromSourcehut {
     owner = "~exec64";
     repo = "imv";
-    rev = "v${version}";
-    sha256 = "sha256-aJ2EXgsS0WUTxMqC1Q+uOWLG8BeuwAyXPmJB/9/NCCU=";
+    tag = "v${version}";
+    hash = "sha256-sOlWSv1GqdYzooTvcJjXxJI3pwWWJnlUpbGZgUAFYm0=";
   };
 
   mesonFlags = [
@@ -107,7 +122,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     cmocka
-    icu75
+    icu
     libxkbcommon
     pango
     inih
@@ -115,19 +130,6 @@ stdenv.mkDerivation rec {
   ++ windowSystems."${withWindowSystem}"
   ++ map (b: backends."${b}") withBackends;
 
-  patches = [
-    (fetchpatch {
-      # https://lists.sr.ht/~exec64/imv-devel/patches/55937
-      name = "update libnsgif backend";
-      url = "https://lists.sr.ht/~exec64/imv-devel/%3C20241113012702.30521-2-reallyjohnreed@gmail.com%3E/raw";
-      hash = "sha256-/OQeDfIkPtJIIZwL8jYVRy0B7LSBi9/NvAdPoDm851k=";
-    })
-  ];
-
-  postInstall = ''
-    install -Dm644 ../files/imv.desktop $out/share/applications/
-  '';
-
   postFixup = lib.optionalString (withWindowSystem == "all") ''
     # The `bin/imv` script assumes imv-wayland or imv-x11 in PATH,
     # so we have to fix those to the binaries we installed into the /nix/store
