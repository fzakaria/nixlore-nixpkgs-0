From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flsmg: 4.0.23 -> 4.0.24
Date: Fri, 14 Aug 2026 03:28:31 +0000
Message-ID: <552509.patch.f472fcf4192e@nixpkgs.nixlore.dev>
In-Reply-To: <552509@nixpkgs.nixlore.dev>
References: <552509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552509/commits/f472fcf4192ed1a6365888dfbde0fc60bbc6a42a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `versionCheckHook`
Added `patches` to include missing header file `pthread.h`. Without it
the build will fail with:
  > widgets/font_browser.cxx: In function 'void find_fonts()':
       > widgets/font_browser.cxx:391:13: error: 'pthread_create' was not de
       >   391 |         if (pthread_create(&find_font_thread, NULL, find_fi
       >       |             ^~~~~~~~~~~~~~
       >       |             pthread_t
       > make[2]: *** [Makefile:3513: widgets/flmsg-font_browser.o] Error 1
---
 .../fl/flmsg/add-missing-pthread-include.patch     | 13 +++++++++++++
 pkgs/by-name/fl/flmsg/package.nix                  | 14 +++++++++++---
 2 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/fl/flmsg/add-missing-pthread-include.patch

diff --git a/pkgs/by-name/fl/flmsg/add-missing-pthread-include.patch b/pkgs/by-name/fl/flmsg/add-missing-pthread-include.patch
new file mode 100644
index 000000000000..ed3d6e14332a
--- /dev/null
+++ b/pkgs/by-name/fl/flmsg/add-missing-pthread-include.patch
@@ -0,0 +1,13 @@
+font_browser.cxx uses pthread_create and pthread_t, but never includes <pthread.h>
+The header is likely pulled from a different header that includes it; however, on stricter/newer compilers it will fail (It needs the header to be explicity included in the file it is called in)
+
+--- a/src/widgets/font_browser.cxx
++++ b/src/widgets/font_browser.cxx
+@@ -33,6 +33,7 @@
+ #include <string>
+ #include <cstdio>
+ #include <stdint.h>
++#include <pthread.h>
+
+ #include <FL/Fl.H>
+ #include <FL/Fl_Color_Chooser.H>
diff --git a/pkgs/by-name/fl/flmsg/package.nix b/pkgs/by-name/fl/flmsg/package.nix
index 62a13a673d94..98e4360d7cf6 100644
--- a/pkgs/by-name/fl/flmsg/package.nix
+++ b/pkgs/by-name/fl/flmsg/package.nix
@@ -5,17 +5,22 @@
   fltk_1_3,
   libjpeg,
   pkg-config,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "4.0.23";
+  version = "4.0.24";
   pname = "flmsg";
-
   src = fetchurl {
     url = "mirror://sourceforge/fldigi/flmsg-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-3eR0wrzkNjlqm5xW5dtgihs33cVUmZeS0/rf+xnPeRY=";
+    sha256 = "sha256-kzQHmND5zK/Hy40Z0RRstnJ5x5cjxDax0l2idjmeBpQ=";
   };
 
+  #This has been reported to upstream via email : w1hkj@w1hkj.com
+  patches = [
+    ./add-missing-pthread-include.patch
+  ];
+
   buildInputs = [
     fltk_1_3
     libjpeg
@@ -25,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Digital modem message program";
     homepage = "https://sourceforge.net/projects/fldigi/";
