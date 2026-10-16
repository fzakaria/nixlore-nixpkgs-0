From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] krita-unwrapped: fix for qt 6.12
Date: Fri, 16 Oct 2026 16:01:58 +0000
Message-ID: <574890.patch.0db744dbab0e@nixpkgs.nixlore.dev>
In-Reply-To: <574890@nixpkgs.nixlore.dev>
References: <574890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574890/commits/0db744dbab0ebba807b326da1c736e17efb673c0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita-unwrapped/package.nix | 27 ++++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index 7ad8f214b2b4..32aa6eb27b45 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -7,6 +7,7 @@
   eigen_5,
   exiv2,
   fetchurl,
+  fetchpatch,
   fftw,
   fribidi,
   giflib,
@@ -123,20 +124,22 @@ stdenv.mkDerivation (finalAttrs: {
 
       substituteInPlace plugins/impex/jp2/jp2_converter.cc \
         --replace '<openjpeg.h>' '<${openjpeg.incDir}/openjpeg.h>'
-    ''
-    # https://invent.kde.org/graphics/krita/-/commit/30182dbfe789c9b44e5762978bf9ebb22c4f72b6
-    + ''
-      patch -p1 <<EOF
-      --- a/cmake/modules/SIPMacros.cmake
-      +++ b/cmake/modules/SIPMacros.cmake
-      @@ -152,3 +152,3 @@
-               if (QT_MAJOR_VERSION STREQUAL "6")
-      -            set(abi_version "13.0")
-      +            set(abi_version "13.8")
-                   set(sip_disabled_features "[\"Krita_Qt5\"]")
-      EOF
     '';
 
+  patches = [
+    (fetchpatch {
+      # Update SIP ABI to 13.8
+      url = "https://invent.kde.org/graphics/krita/-/commit/30182dbfe789c9b44e5762978bf9ebb22c4f72b6.patch";
+      hash = "sha256-IZNaRmDYnj7M+7gg3fqHrhI+t5fgE6/ecxWW6slvX4g=";
+    })
+    (fetchpatch {
+      # qt 6.12 support
+      # Fix invalid widget class name
+      url = "https://invent.kde.org/graphics/krita/-/commit/3f5b2882017f4e12c9b021de0ea24e6dd2eb26dd.patch";
+      hash = "sha256-Oq/ojwTYt2bmXQm0UuIVCIN+7PVgTO1WGbcFUnDDFIA=";
+    })
+  ];
+
   cmakeBuildType = "RelWithDebInfo";
 
   cmakeFlags = [
