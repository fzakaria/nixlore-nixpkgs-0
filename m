From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/76] indilib: 2.2.0 -> 2.2.4.2
Date: Thu, 27 Aug 2026 19:20:14 +0000
Message-ID: <557137.patch.44960af248d1@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/44960af248d1a8a7b91cbfafaf2136447785dbfc
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/indilib/default.nix     | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index a4b8a21ca9dc..3a98610d894c 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -4,17 +4,21 @@
   fetchFromGitHub,
   bash,
   cmake,
+  pkg-config,
   cfitsio,
+  curl,
   libusb1,
   kmod,
   zlib,
   boost,
   libev,
   libnova,
-  curl,
+  libtheora,
+  libxisf,
   libjpeg,
   gsl,
   fftw,
+  rtl-sdr-librtlsdr,
   gtest,
   udevCheckHook,
   versionCheckHook,
@@ -23,38 +27,42 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "indilib";
-  version = "2.2.0";
+  version = "2.2.4.2";
 
   src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XTb+etafMRTP/Arb087s+kZoqFT50RT1fpVDeHaGdmY=";
+    hash = "sha256-DISO8UHrH0cjXe+xTAOdFRce61tOk0SS/CAdsen9cXA=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   nativeInstallCheckInputs = [
-    versionCheckHook
     udevCheckHook
   ];
 
   buildInputs = [
-    curl
+    boost
     cfitsio
+    curl
+    fftw
+    gsl
     libev
+    libjpeg
+    libnova
+    libtheora
     libusb1
+    libxisf
+    rtl-sdr-librtlsdr
     zlib
-    boost
-    libnova
-    libjpeg
-    gsl
-    fftw
   ];
 
   cmakeFlags = [
+    "-DFIX_WARNINGS=OFF" # disable Werror, which can break the build on newer compilers
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
   ]
