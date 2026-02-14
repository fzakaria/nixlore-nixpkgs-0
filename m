From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rakarrack: move to by-name/
Date: Sat, 14 Feb 2026 06:59:49 +0000
Message-ID: <490317.patch.3f3cdbe36295@nixpkgs.nixlore.dev>
In-Reply-To: <490317@nixpkgs.nixlore.dev>
References: <490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490317/commits/3f3cdbe362958a68039318ab4c4a620d196aa948
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rakarrack/default.nix | 56 -------------------
 .../audio/rakarrack/fltk-path.patch           | 35 ------------
 .../audio/rakarrack/looper-preset.patch       | 11 ----
 pkgs/by-name/ra/rakarrack/fltk-path.patch     | 35 ++++++++++++
 pkgs/by-name/ra/rakarrack/looper-preset.patch | 11 ++++
 pkgs/by-name/ra/rakarrack/package.nix         | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 102 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/audio/rakarrack/default.nix
 delete mode 100644 pkgs/applications/audio/rakarrack/fltk-path.patch
 delete mode 100644 pkgs/applications/audio/rakarrack/looper-preset.patch
 create mode 100644 pkgs/by-name/ra/rakarrack/fltk-path.patch
 create mode 100644 pkgs/by-name/ra/rakarrack/looper-preset.patch
 create mode 100644 pkgs/by-name/ra/rakarrack/package.nix

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
deleted file mode 100644
index 08d7d1d961f8..000000000000
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  alsa-lib-with-plugins,
-  alsa-utils,
-  fltk,
-  libjack2,
-  libxft,
-  libxpm,
-  libjpeg,
-  libpng,
-  libsamplerate,
-  libsndfile,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rakarrack";
-  version = "0.6.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/rakarrack/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
-    sha256 = "1rpf63pdn54c4yg13k7cb1w1c7zsvl97c4qxcpz41c8l91xd55kn";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  patches = [
-    ./fltk-path.patch
-    # https://sourceforge.net/p/rakarrack/git/merge-requests/2/
-    ./looper-preset.patch
-  ];
-
-  buildInputs = [
-    alsa-lib-with-plugins
-    alsa-utils
-    fltk
-    libjack2
-    libxft
-    libxpm
-    libjpeg
-    libpng
-    libsamplerate
-    libsndfile
-    zlib
-  ];
-
-  meta = {
-    description = "Multi-effects processor emulating a guitar effects pedalboard";
-    homepage = "https://rakarrack.sourceforge.net";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/applications/audio/rakarrack/fltk-path.patch b/pkgs/applications/audio/rakarrack/fltk-path.patch
deleted file mode 100644
index 8f042bd3a669..000000000000
--- a/pkgs/applications/audio/rakarrack/fltk-path.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-commit 47245c3fd30dc326fedd7cdae444ddcf0fd97490
-Author: holborn <holborn@users.sourceforge.net>
-Date:   Tue Apr 19 15:02:26 2011 +0100
-
-            Fix FL path
-    
-    	modified:   src/global.h
-    	modified:   src/process.C
-
-diff --git a/src/global.h b/src/global.h
-index fc74b06..3e33da9 100644
---- a/src/global.h
-+++ b/src/global.h
-@@ -176,7 +176,7 @@ return y;
- #include <X11/xpm.h>
- #include <jack/jack.h>
- #include <jack/midiport.h>
--#include <Fl/Fl_Preferences.H>
-+#include <FL/Fl_Preferences.H>
- #include "FPreset.h"
- #include "Reverb.h"
- #include "Chorus.h"
-diff --git a/src/process.C b/src/process.C
-index 51bbc65..c993ff8 100644
---- a/src/process.C
-+++ b/src/process.C
-@@ -28,7 +28,7 @@
- #include <fcntl.h>
- #include <sys/types.h>
- #include <unistd.h>
--#include <Fl/Fl_Preferences.H>
-+#include <FL/Fl_Preferences.H>
- #include "global.h"
- 
- int Pexitprogram, preset;
diff --git a/pkgs/applications/audio/rakarrack/looper-preset.patch b/pkgs/applications/audio/rakarrack/looper-preset.patch
deleted file mode 100644
index 42e5057dcefe..000000000000
--- a/pkgs/applications/audio/rakarrack/looper-preset.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -Naurd rakarrack-0.6.1/src/Looper.C rakarrack-0.6.1-segfault/src/Looper.C
---- rakarrack-0.6.1/src/Looper.C	2010-10-01 01:27:55.000000000 +0000
-+++ rakarrack-0.6.1-segfault/src/Looper.C	2023-12-08 21:12:31.818569726 +0000
-@@ -34,6 +34,7 @@
-   efxoutr = efxoutr_;
- 
-   //default values
-+      Ppreset = 0;
-       Pclear = 1;
-       Pplay = 0;
-       Precord = 0;
diff --git a/pkgs/by-name/ra/rakarrack/fltk-path.patch b/pkgs/by-name/ra/rakarrack/fltk-path.patch
new file mode 100644
index 000000000000..8f042bd3a669
--- /dev/null
+++ b/pkgs/by-name/ra/rakarrack/fltk-path.patch
@@ -0,0 +1,35 @@
+commit 47245c3fd30dc326fedd7cdae444ddcf0fd97490
+Author: holborn <holborn@users.sourceforge.net>
+Date:   Tue Apr 19 15:02:26 2011 +0100
+
+            Fix FL path
+    
+    	modified:   src/global.h
+    	modified:   src/process.C
+
+diff --git a/src/global.h b/src/global.h
+index fc74b06..3e33da9 100644
+--- a/src/global.h
++++ b/src/global.h
+@@ -176,7 +176,7 @@ return y;
+ #include <X11/xpm.h>
+ #include <jack/jack.h>
+ #include <jack/midiport.h>
+-#include <Fl/Fl_Preferences.H>
++#include <FL/Fl_Preferences.H>
+ #include "FPreset.h"
+ #include "Reverb.h"
+ #include "Chorus.h"
+diff --git a/src/process.C b/src/process.C
+index 51bbc65..c993ff8 100644
+--- a/src/process.C
++++ b/src/process.C
+@@ -28,7 +28,7 @@
+ #include <fcntl.h>
+ #include <sys/types.h>
+ #include <unistd.h>
+-#include <Fl/Fl_Preferences.H>
++#include <FL/Fl_Preferences.H>
+ #include "global.h"
+ 
+ int Pexitprogram, preset;
diff --git a/pkgs/by-name/ra/rakarrack/looper-preset.patch b/pkgs/by-name/ra/rakarrack/looper-preset.patch
new file mode 100644
index 000000000000..42e5057dcefe
--- /dev/null
+++ b/pkgs/by-name/ra/rakarrack/looper-preset.patch
@@ -0,0 +1,11 @@
+diff -Naurd rakarrack-0.6.1/src/Looper.C rakarrack-0.6.1-segfault/src/Looper.C
+--- rakarrack-0.6.1/src/Looper.C	2010-10-01 01:27:55.000000000 +0000
++++ rakarrack-0.6.1-segfault/src/Looper.C	2023-12-08 21:12:31.818569726 +0000
+@@ -34,6 +34,7 @@
+   efxoutr = efxoutr_;
+ 
+   //default values
++      Ppreset = 0;
+       Pclear = 1;
+       Pplay = 0;
+       Precord = 0;
diff --git a/pkgs/by-name/ra/rakarrack/package.nix b/pkgs/by-name/ra/rakarrack/package.nix
new file mode 100644
index 000000000000..7a3952329571
--- /dev/null
+++ b/pkgs/by-name/ra/rakarrack/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib-with-plugins,
+  alsa-utils,
+  fltk_1_3,
+  libjack2,
+  libxft,
+  libxpm,
+  libjpeg,
+  libpng,
+  libsamplerate,
+  libsndfile,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rakarrack";
+  version = "0.6.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/rakarrack/rakarrack-${finalAttrs.version}.tar.bz2";
+    sha256 = "1rpf63pdn54c4yg13k7cb1w1c7zsvl97c4qxcpz41c8l91xd55kn";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  patches = [
+    ./fltk-path.patch
+    # https://sourceforge.net/p/rakarrack/git/merge-requests/2/
+    ./looper-preset.patch
+  ];
+
+  buildInputs = [
+    alsa-lib-with-plugins
+    alsa-utils
+    fltk_1_3
+    libjack2
+    libxft
+    libxpm
+    libjpeg
+    libpng
+    libsamplerate
+    libsndfile
+    zlib
+  ];
+
+  meta = {
+    description = "Multi-effects processor emulating a guitar effects pedalboard";
+    homepage = "https://rakarrack.sourceforge.net";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12e1255cf57d..8a4e11f44a39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10597,10 +10597,6 @@ with pkgs;
     withXineBackend = true;
   };
 
-  rakarrack = callPackage ../applications/audio/rakarrack {
-    fltk = fltk_1_3;
-  };
-
   rawtherapee = callPackage ../applications/graphics/rawtherapee {
     fftw = fftwSinglePrec;
   };
