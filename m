From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pygame-original: rename from pygame
Date: Thu, 01 Jan 2026 15:26:47 +0000
Message-ID: <475917.patch.5c04378be292@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917/commits/5c04378be29272c6f92c0a6f13d5f25041d00821
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an alias, because that would break eval

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 ...rmat-instead-of-creating-it-manually.patch |  53 +++++++
 ...Use-SDL_HasSurfaceRLE-when-available.patch |  54 +++++++
 ...t-touch-devices-support-get_num_fing.patch |  29 ++++
 .../pygame-original/default.nix               | 138 ++++++++++++++++++
 .../fix-dependency-finding.patch              |  41 ++++++
 .../pygame-original/skip-mixer-test.patch     |  12 ++
 .../pygame-original/skip-rle-tests.patch      |  20 +++
 ...rmat-instead-of-creating-it-manually.patch |  53 -------
 ...Use-SDL_HasSurfaceRLE-when-available.patch |  54 -------
 ...t-touch-devices-support-get_num_fing.patch |  29 ----
 .../python-modules/pygame/default.nix         | 138 ------------------
 .../pygame/fix-dependency-finding.patch       |  41 ------
 .../pygame/skip-mixer-test.patch              |  12 --
 .../pygame/skip-rle-tests.patch               |  20 ---
 pkgs/top-level/python-packages.nix            |   4 +-
 15 files changed, 350 insertions(+), 348 deletions(-)
 create mode 100644 pkgs/development/python-modules/pygame-original/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
 create mode 100644 pkgs/development/python-modules/pygame-original/0001-Use-SDL_HasSurfaceRLE-when-available.patch
 create mode 100644 pkgs/development/python-modules/pygame-original/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
 create mode 100644 pkgs/development/python-modules/pygame-original/default.nix
 create mode 100644 pkgs/development/python-modules/pygame-original/fix-dependency-finding.patch
 create mode 100644 pkgs/development/python-modules/pygame-original/skip-mixer-test.patch
 create mode 100644 pkgs/development/python-modules/pygame-original/skip-rle-tests.patch
 delete mode 100644 pkgs/development/python-modules/pygame/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
 delete mode 100644 pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch
 delete mode 100644 pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
 delete mode 100644 pkgs/development/python-modules/pygame/default.nix
 delete mode 100644 pkgs/development/python-modules/pygame/fix-dependency-finding.patch
 delete mode 100644 pkgs/development/python-modules/pygame/skip-mixer-test.patch
 delete mode 100644 pkgs/development/python-modules/pygame/skip-rle-tests.patch

diff --git a/pkgs/development/python-modules/pygame-original/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch b/pkgs/development/python-modules/pygame-original/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
new file mode 100644
index 000000000000..d786e1f248a5
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
@@ -0,0 +1,53 @@
+From bc1a52062adfacc94661883157dd4ef58e00e031 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Sat, 8 Nov 2025 14:48:04 +0100
+Subject: [PATCH] Use SDL_AllocFormat instead of creating it manually
+
+According to the docs, `SDL_PixelFormat` is a read-only structure.
+Creating it manually leaves out some important fields like `format` and
+`next` pointer to be undefined.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ src_c/surface.c | 25 +++++++------------------
+ 1 file changed, 7 insertions(+), 18 deletions(-)
+
+diff --git a/src_c/surface.c b/src_c/surface.c
+index 958ce43f..9be3d8fb 100644
+--- a/src_c/surface.c
++++ b/src_c/surface.c
+@@ -3730,24 +3730,13 @@ pgSurface_Blit(pgSurfaceObject *dstobj, pgSurfaceObject *srcobj,
+         }
+         else {
+             SDL_PixelFormat *fmt = src->format;
+-            SDL_PixelFormat newfmt;
+-
+-            newfmt.palette = 0; /* Set NULL (or SDL gets confused) */
+-            newfmt.BitsPerPixel = fmt->BitsPerPixel;
+-            newfmt.BytesPerPixel = fmt->BytesPerPixel;
+-            newfmt.Amask = 0;
+-            newfmt.Rmask = fmt->Rmask;
+-            newfmt.Gmask = fmt->Gmask;
+-            newfmt.Bmask = fmt->Bmask;
+-            newfmt.Ashift = 0;
+-            newfmt.Rshift = fmt->Rshift;
+-            newfmt.Gshift = fmt->Gshift;
+-            newfmt.Bshift = fmt->Bshift;
+-            newfmt.Aloss = 0;
+-            newfmt.Rloss = fmt->Rloss;
+-            newfmt.Gloss = fmt->Gloss;
+-            newfmt.Bloss = fmt->Bloss;
+-            src = SDL_ConvertSurface(src, &newfmt, 0);
++            SDL_PixelFormat *newfmt =
++                SDL_AllocFormat(SDL_MasksToPixelFormatEnum(
++                    fmt->BitsPerPixel, fmt->Rmask, fmt->Gmask, fmt->Bmask, 0));
++
++            src = SDL_ConvertSurface(src, newfmt, 0);
++
++            SDL_FreeFormat(newfmt);
+             if (src) {
+                 result = SDL_BlitSurface(src, srcrect, dst, dstrect);
+                 SDL_FreeSurface(src);
+-- 
+2.51.0
+
diff --git a/pkgs/development/python-modules/pygame-original/0001-Use-SDL_HasSurfaceRLE-when-available.patch b/pkgs/development/python-modules/pygame-original/0001-Use-SDL_HasSurfaceRLE-when-available.patch
new file mode 100644
index 000000000000..d37d5ade5dff
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/0001-Use-SDL_HasSurfaceRLE-when-available.patch
@@ -0,0 +1,54 @@
+From fb4a3d427898ed0a1fcf1e6795584a5a66a9cb3b Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Thu, 15 May 2025 18:24:56 +0200
+Subject: [PATCH 1/2] Use SDL_HasSurfaceRLE when available
+
+The hack does not work with sdl2-compat due to a different surface
+internals.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ src_c/surface.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/src_c/surface.c b/src_c/surface.c
+index 958ce43f..ee9991fb 100644
+--- a/src_c/surface.c
++++ b/src_c/surface.c
+@@ -63,6 +63,7 @@ typedef struct pg_bufferinternal_s {
+     Py_ssize_t mem[6];      /* Enough memory for dim 3 shape and strides  */
+ } pg_bufferinternal;
+ 
++#if !SDL_VERSION_ATLEAST(2, 0, 14)
+ /* copy of SDL Blit mapping definitions to enable pointer casting hack
+    for checking state of the SDL_COPY_RLE_DESIRED flag */
+ #define PGS_COPY_RLE_DESIRED 0x00001000
+@@ -97,6 +98,9 @@ typedef struct pg_BlitMap {
+     Uint32 src_palette_version;
+ } pg_BlitMap;
+ /* end PGS_COPY_RLE_DESIRED hack definitions */
++#else
++#define pg_HasSurfaceRLE SDL_HasSurfaceRLE
++#endif
+ 
+ int
+ pgSurface_Blit(pgSurfaceObject *dstobj, pgSurfaceObject *srcobj,
+@@ -2212,6 +2216,7 @@ surf_scroll(PyObject *self, PyObject *args, PyObject *keywds)
+     Py_RETURN_NONE;
+ }
+ 
++#if !SDL_VERSION_ATLEAST(2, 0, 14)
+ int
+ pg_HasSurfaceRLE(SDL_Surface *surface)
+ {
+@@ -2230,6 +2235,7 @@ pg_HasSurfaceRLE(SDL_Surface *surface)
+ 
+     return SDL_TRUE;
+ }
++#endif
+ 
+ static int
+ _PgSurface_SrcAlpha(SDL_Surface *surf)
+-- 
+2.49.0
+
diff --git a/pkgs/development/python-modules/pygame-original/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch b/pkgs/development/python-modules/pygame-original/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
new file mode 100644
index 000000000000..8e70cd5c6fdc
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
@@ -0,0 +1,29 @@
+From ca46aa2bea7a67fbac55d7228026623def0aca9d Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Fri, 16 May 2025 17:39:24 +0200
+Subject: [PATCH 2/2] Don't assume that touch devices support get_num_fingers
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ test/touch_test.py | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/test/touch_test.py b/test/touch_test.py
+index 259a2c70..e8e58161 100644
+--- a/test/touch_test.py
++++ b/test/touch_test.py
+@@ -30,7 +30,10 @@ class TouchTest(unittest.TestCase):
+ 
+     @unittest.skipIf(not has_touchdevice, "no touch devices found")
+     def test_num_fingers(self):
+-        touch.get_num_fingers(touch.get_device(0))
++        # sdl2-compat reports pens/styli as touch devices but they don't
++        # support get_num_fingers, they can be distinguished by negative id
++        if touch.get_device(0) >= 0:
++            touch.get_num_fingers(touch.get_device(0))
+ 
+     def test_num_fingers__invalid(self):
+         self.assertRaises(TypeError, touch.get_num_fingers, "test")
+-- 
+2.49.0
+
diff --git a/pkgs/development/python-modules/pygame-original/default.nix b/pkgs/development/python-modules/pygame-original/default.nix
new file mode 100644
index 000000000000..b18635e7d4b3
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/default.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+  fontconfig,
+  python,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # nativeBuildInputs
+  SDL2,
+  pkg-config,
+
+  # buildInputs
+  freetype,
+  libjpeg,
+  libpng,
+  libX11,
+  portmidi,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+}:
+
+buildPythonPackage rec {
+  pname = "pygame";
+  version = "2.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pygame";
+    repo = "pygame";
+    tag = version;
+    # Unicode file names lead to different checksums on HFS+ vs. other
+    # filesystems because of unicode normalisation. The documentation
+    # has such files and will be removed.
+    hash = "sha256-paSDF0oPogq0g0HSDRagGu0OfsqIku6q4GGAMveGntk=";
+    postFetch = "rm -rf $out/docs/reST";
+  };
+
+  patches = [
+    # Patch pygame's dependency resolution to let it find build inputs
+    (replaceVars ./fix-dependency-finding.patch {
+      buildinputs_include = builtins.toJSON (
+        builtins.concatMap (dep: [
+          "${lib.getDev dep}/"
+          "${lib.getDev dep}/include"
+          "${lib.getDev dep}/include/SDL2"
+        ]) buildInputs
+      );
+      buildinputs_lib = builtins.toJSON (
+        builtins.concatMap (dep: [
+          "${lib.getLib dep}/"
+          "${lib.getLib dep}/lib"
+        ]) buildInputs
+      );
+    })
+
+    # mixer queue test returns busy queue when it shouldn't
+    ./skip-mixer-test.patch
+
+    # Can be removed with the next SDL3 bump.
+    ./skip-rle-tests.patch
+
+    # https://github.com/pygame/pygame/pull/4497
+    ./0001-Use-SDL_HasSurfaceRLE-when-available.patch
+    ./0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
+
+    # https://github.com/pygame/pygame/pull/4651
+    ./0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src_py/sysfont.py \
+      --replace-fail 'path="fc-list"' 'path="${fontconfig}/bin/fc-list"' \
+      --replace-fail /usr/X11/bin/fc-list ${fontconfig}/bin/fc-list
+  '';
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    SDL2
+    pkg-config
+  ];
+
+  buildInputs = [
+    freetype
+    libjpeg
+    libpng
+    libX11
+    portmidi
+    SDL2
+    (SDL2_image.override { enableSTB = false; })
+    SDL2_mixer
+    SDL2_ttf
+  ];
+
+  preConfigure = ''
+    ${python.pythonOnBuildForHost.interpreter} buildconfig/config.py
+  '';
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
+  };
+
+  checkPhase = ''
+    runHook preCheck
+
+    # No audio or video device in test environment
+    export SDL_VIDEODRIVER=dummy
+    export SDL_AUDIODRIVER=disk
+    # traceback for segfaults
+    export PYTHONFAULTHANDLER=1
+
+    ${python.interpreter} -m pygame.tests -v \
+      --exclude opengl,timing \
+      --time_out 300
+
+    runHook postCheck
+  '';
+  pythonImportsCheck = [ "pygame" ];
+
+  meta = {
+    description = "Python library for games (original distribution)";
+    homepage = "https://www.pygame.org/";
+    changelog = "https://github.com/pygame/pygame/releases/tag/${src.tag}";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/pygame-original/fix-dependency-finding.patch b/pkgs/development/python-modules/pygame-original/fix-dependency-finding.patch
new file mode 100644
index 000000000000..5e39dff13575
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/fix-dependency-finding.patch
@@ -0,0 +1,41 @@
+diff --git a/buildconfig/config_darwin.py b/buildconfig/config_darwin.py
+index 9503ea70..d0d3ab6e 100644
+--- a/buildconfig/config_darwin.py
++++ b/buildconfig/config_darwin.py
+@@ -140,16 +140,8 @@ def main(auto_config=False):
+     ])
+ 
+     print('Hunting dependencies...')
+-    incdirs = ['/usr/local/include', '/opt/homebrew/include']
+-    incdirs.extend(['/usr/local/include/SDL2', '/opt/homebrew/include/SDL2', '/opt/local/include/SDL2'])
+-
+-    incdirs.extend([
+-       #'/usr/X11/include',
+-       '/opt/local/include',
+-       '/opt/local/include/freetype2/freetype']
+-    )
+-    #libdirs = ['/usr/local/lib', '/usr/X11/lib', '/opt/local/lib']
+-    libdirs = ['/usr/local/lib', '/opt/local/lib', '/opt/homebrew/lib']
++    incdirs = @buildinputs_include@
++    libdirs = @buildinputs_lib@
+ 
+     for d in DEPS:
+         if isinstance(d, (list, tuple)):
+diff --git a/buildconfig/config_unix.py b/buildconfig/config_unix.py
+index 3eba5b5c..53cc6233 100644
+--- a/buildconfig/config_unix.py
++++ b/buildconfig/config_unix.py
+@@ -240,11 +240,8 @@ def main(auto_config=False):
+     if not DEPS[0].found:
+         raise RuntimeError('Unable to run "sdl-config". Please make sure a development version of SDL is installed.')
+ 
+-    incdirs = []
+-    libdirs = []
+-    for extrabase in extrabases:
+-        incdirs += [extrabase + d for d in origincdirs]
+-        libdirs += [extrabase + d for d in origlibdirs]
++    incdirs = @buildinputs_include@
++    libdirs = @buildinputs_lib@
+ 
+     for arg in DEPS[0].cflags.split():
+         if arg[:2] == '-I':
diff --git a/pkgs/development/python-modules/pygame-original/skip-mixer-test.patch b/pkgs/development/python-modules/pygame-original/skip-mixer-test.patch
new file mode 100644
index 000000000000..3a316ca41c50
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/skip-mixer-test.patch
@@ -0,0 +1,12 @@
+diff --git a/test/mixer_test.py b/test/mixer_test.py
+index 0b11c5a3..2d5b2cd5 100644
+--- a/test/mixer_test.py
++++ b/test/mixer_test.py
+@@ -809,6 +809,7 @@ class ChannelTypeTest(unittest.TestCase):
+         with self.assertRaisesRegex(pygame.error, "mixer not initialized"):
+             channel.unpause()
+ 
++    @unittest.skip("call to get_busy() returns true")
+     def test_queue(self):
+         """
+         Ensure the Channel.queue() works correctly
diff --git a/pkgs/development/python-modules/pygame-original/skip-rle-tests.patch b/pkgs/development/python-modules/pygame-original/skip-rle-tests.patch
new file mode 100644
index 000000000000..5f9c6be928d4
--- /dev/null
+++ b/pkgs/development/python-modules/pygame-original/skip-rle-tests.patch
@@ -0,0 +1,20 @@
+diff --git a/test/surface_test.py b/test/surface_test.py
+index b1147d27..c7ba2928 100644
+--- a/test/surface_test.py
++++ b/test/surface_test.py
+@@ -346,6 +346,7 @@ class SurfaceTypeTest(unittest.TestCase):
+         finally:
+             pygame.display.quit()
+ 
++    @unittest.skipIf(True, "https://github.com/libsdl-org/SDL/pull/14429")
+     def test_solarwolf_rle_usage_2(self):
+         """Test for RLE status after setting alpha"""
+ 
+@@ -377,6 +378,7 @@ class SurfaceTypeTest(unittest.TestCase):
+         finally:
+             pygame.display.quit()
+ 
++    @unittest.skipIf(True, "https://github.com/libsdl-org/SDL/issues/14424")
+     def test_set_alpha__set_colorkey_rle(self):
+         pygame.display.init()
+         try:
diff --git a/pkgs/development/python-modules/pygame/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch b/pkgs/development/python-modules/pygame/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
deleted file mode 100644
index d786e1f248a5..000000000000
--- a/pkgs/development/python-modules/pygame/0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From bc1a52062adfacc94661883157dd4ef58e00e031 Mon Sep 17 00:00:00 2001
-From: Marcin Serwin <marcin@serwin.dev>
-Date: Sat, 8 Nov 2025 14:48:04 +0100
-Subject: [PATCH] Use SDL_AllocFormat instead of creating it manually
-
-According to the docs, `SDL_PixelFormat` is a read-only structure.
-Creating it manually leaves out some important fields like `format` and
-`next` pointer to be undefined.
-
-Signed-off-by: Marcin Serwin <marcin@serwin.dev>
----
- src_c/surface.c | 25 +++++++------------------
- 1 file changed, 7 insertions(+), 18 deletions(-)
-
-diff --git a/src_c/surface.c b/src_c/surface.c
-index 958ce43f..9be3d8fb 100644
---- a/src_c/surface.c
-+++ b/src_c/surface.c
-@@ -3730,24 +3730,13 @@ pgSurface_Blit(pgSurfaceObject *dstobj, pgSurfaceObject *srcobj,
-         }
-         else {
-             SDL_PixelFormat *fmt = src->format;
--            SDL_PixelFormat newfmt;
--
--            newfmt.palette = 0; /* Set NULL (or SDL gets confused) */
--            newfmt.BitsPerPixel = fmt->BitsPerPixel;
--            newfmt.BytesPerPixel = fmt->BytesPerPixel;
--            newfmt.Amask = 0;
--            newfmt.Rmask = fmt->Rmask;
--            newfmt.Gmask = fmt->Gmask;
--            newfmt.Bmask = fmt->Bmask;
--            newfmt.Ashift = 0;
--            newfmt.Rshift = fmt->Rshift;
--            newfmt.Gshift = fmt->Gshift;
--            newfmt.Bshift = fmt->Bshift;
--            newfmt.Aloss = 0;
--            newfmt.Rloss = fmt->Rloss;
--            newfmt.Gloss = fmt->Gloss;
--            newfmt.Bloss = fmt->Bloss;
--            src = SDL_ConvertSurface(src, &newfmt, 0);
-+            SDL_PixelFormat *newfmt =
-+                SDL_AllocFormat(SDL_MasksToPixelFormatEnum(
-+                    fmt->BitsPerPixel, fmt->Rmask, fmt->Gmask, fmt->Bmask, 0));
-+
-+            src = SDL_ConvertSurface(src, newfmt, 0);
-+
-+            SDL_FreeFormat(newfmt);
-             if (src) {
-                 result = SDL_BlitSurface(src, srcrect, dst, dstrect);
-                 SDL_FreeSurface(src);
--- 
-2.51.0
-
diff --git a/pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch b/pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch
deleted file mode 100644
index d37d5ade5dff..000000000000
--- a/pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From fb4a3d427898ed0a1fcf1e6795584a5a66a9cb3b Mon Sep 17 00:00:00 2001
-From: Marcin Serwin <marcin@serwin.dev>
-Date: Thu, 15 May 2025 18:24:56 +0200
-Subject: [PATCH 1/2] Use SDL_HasSurfaceRLE when available
-
-The hack does not work with sdl2-compat due to a different surface
-internals.
-
-Signed-off-by: Marcin Serwin <marcin@serwin.dev>
----
- src_c/surface.c | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/src_c/surface.c b/src_c/surface.c
-index 958ce43f..ee9991fb 100644
---- a/src_c/surface.c
-+++ b/src_c/surface.c
-@@ -63,6 +63,7 @@ typedef struct pg_bufferinternal_s {
-     Py_ssize_t mem[6];      /* Enough memory for dim 3 shape and strides  */
- } pg_bufferinternal;
- 
-+#if !SDL_VERSION_ATLEAST(2, 0, 14)
- /* copy of SDL Blit mapping definitions to enable pointer casting hack
-    for checking state of the SDL_COPY_RLE_DESIRED flag */
- #define PGS_COPY_RLE_DESIRED 0x00001000
-@@ -97,6 +98,9 @@ typedef struct pg_BlitMap {
-     Uint32 src_palette_version;
- } pg_BlitMap;
- /* end PGS_COPY_RLE_DESIRED hack definitions */
-+#else
-+#define pg_HasSurfaceRLE SDL_HasSurfaceRLE
-+#endif
- 
- int
- pgSurface_Blit(pgSurfaceObject *dstobj, pgSurfaceObject *srcobj,
-@@ -2212,6 +2216,7 @@ surf_scroll(PyObject *self, PyObject *args, PyObject *keywds)
-     Py_RETURN_NONE;
- }
- 
-+#if !SDL_VERSION_ATLEAST(2, 0, 14)
- int
- pg_HasSurfaceRLE(SDL_Surface *surface)
- {
-@@ -2230,6 +2235,7 @@ pg_HasSurfaceRLE(SDL_Surface *surface)
- 
-     return SDL_TRUE;
- }
-+#endif
- 
- static int
- _PgSurface_SrcAlpha(SDL_Surface *surf)
--- 
-2.49.0
-
diff --git a/pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch b/pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
deleted file mode 100644
index 8e70cd5c6fdc..000000000000
--- a/pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From ca46aa2bea7a67fbac55d7228026623def0aca9d Mon Sep 17 00:00:00 2001
-From: Marcin Serwin <marcin@serwin.dev>
-Date: Fri, 16 May 2025 17:39:24 +0200
-Subject: [PATCH 2/2] Don't assume that touch devices support get_num_fingers
-
-Signed-off-by: Marcin Serwin <marcin@serwin.dev>
----
- test/touch_test.py | 5 ++++-
- 1 file changed, 4 insertions(+), 1 deletion(-)
-
-diff --git a/test/touch_test.py b/test/touch_test.py
-index 259a2c70..e8e58161 100644
---- a/test/touch_test.py
-+++ b/test/touch_test.py
-@@ -30,7 +30,10 @@ class TouchTest(unittest.TestCase):
- 
-     @unittest.skipIf(not has_touchdevice, "no touch devices found")
-     def test_num_fingers(self):
--        touch.get_num_fingers(touch.get_device(0))
-+        # sdl2-compat reports pens/styli as touch devices but they don't
-+        # support get_num_fingers, they can be distinguished by negative id
-+        if touch.get_device(0) >= 0:
-+            touch.get_num_fingers(touch.get_device(0))
- 
-     def test_num_fingers__invalid(self):
-         self.assertRaises(TypeError, touch.get_num_fingers, "test")
--- 
-2.49.0
-
diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
deleted file mode 100644
index d4a4c92f89c8..000000000000
--- a/pkgs/development/python-modules/pygame/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  replaceVars,
-  fontconfig,
-  python,
-
-  # build-system
-  cython,
-  setuptools,
-
-  # nativeBuildInputs
-  SDL2,
-  pkg-config,
-
-  # buildInputs
-  freetype,
-  libjpeg,
-  libpng,
-  libX11,
-  portmidi,
-  SDL2_image,
-  SDL2_mixer,
-  SDL2_ttf,
-}:
-
-buildPythonPackage rec {
-  pname = "pygame";
-  version = "2.6.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pygame";
-    repo = "pygame";
-    tag = version;
-    # Unicode file names lead to different checksums on HFS+ vs. other
-    # filesystems because of unicode normalisation. The documentation
-    # has such files and will be removed.
-    hash = "sha256-paSDF0oPogq0g0HSDRagGu0OfsqIku6q4GGAMveGntk=";
-    postFetch = "rm -rf $out/docs/reST";
-  };
-
-  patches = [
-    # Patch pygame's dependency resolution to let it find build inputs
-    (replaceVars ./fix-dependency-finding.patch {
-      buildinputs_include = builtins.toJSON (
-        builtins.concatMap (dep: [
-          "${lib.getDev dep}/"
-          "${lib.getDev dep}/include"
-          "${lib.getDev dep}/include/SDL2"
-        ]) buildInputs
-      );
-      buildinputs_lib = builtins.toJSON (
-        builtins.concatMap (dep: [
-          "${lib.getLib dep}/"
-          "${lib.getLib dep}/lib"
-        ]) buildInputs
-      );
-    })
-
-    # mixer queue test returns busy queue when it shouldn't
-    ./skip-mixer-test.patch
-
-    # Can be removed with the next SDL3 bump.
-    ./skip-rle-tests.patch
-
-    # https://github.com/pygame/pygame/pull/4497
-    ./0001-Use-SDL_HasSurfaceRLE-when-available.patch
-    ./0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
-
-    # https://github.com/pygame/pygame/pull/4651
-    ./0001-Use-SDL_AllocFormat-instead-of-creating-it-manually.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src_py/sysfont.py \
-      --replace-fail 'path="fc-list"' 'path="${fontconfig}/bin/fc-list"' \
-      --replace-fail /usr/X11/bin/fc-list ${fontconfig}/bin/fc-list
-  '';
-
-  build-system = [
-    cython
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    SDL2
-    pkg-config
-  ];
-
-  buildInputs = [
-    freetype
-    libjpeg
-    libpng
-    libX11
-    portmidi
-    SDL2
-    (SDL2_image.override { enableSTB = false; })
-    SDL2_mixer
-    SDL2_ttf
-  ];
-
-  preConfigure = ''
-    ${python.pythonOnBuildForHost.interpreter} buildconfig/config.py
-  '';
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
-  };
-
-  checkPhase = ''
-    runHook preCheck
-
-    # No audio or video device in test environment
-    export SDL_VIDEODRIVER=dummy
-    export SDL_AUDIODRIVER=disk
-    # traceback for segfaults
-    export PYTHONFAULTHANDLER=1
-
-    ${python.interpreter} -m pygame.tests -v \
-      --exclude opengl,timing \
-      --time_out 300
-
-    runHook postCheck
-  '';
-  pythonImportsCheck = [ "pygame" ];
-
-  meta = {
-    description = "Python library for games";
-    homepage = "https://www.pygame.org/";
-    changelog = "https://github.com/pygame/pygame/releases/tag/${src.tag}";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ emilytrau ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/python-modules/pygame/fix-dependency-finding.patch b/pkgs/development/python-modules/pygame/fix-dependency-finding.patch
deleted file mode 100644
index 5e39dff13575..000000000000
--- a/pkgs/development/python-modules/pygame/fix-dependency-finding.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-diff --git a/buildconfig/config_darwin.py b/buildconfig/config_darwin.py
-index 9503ea70..d0d3ab6e 100644
---- a/buildconfig/config_darwin.py
-+++ b/buildconfig/config_darwin.py
-@@ -140,16 +140,8 @@ def main(auto_config=False):
-     ])
- 
-     print('Hunting dependencies...')
--    incdirs = ['/usr/local/include', '/opt/homebrew/include']
--    incdirs.extend(['/usr/local/include/SDL2', '/opt/homebrew/include/SDL2', '/opt/local/include/SDL2'])
--
--    incdirs.extend([
--       #'/usr/X11/include',
--       '/opt/local/include',
--       '/opt/local/include/freetype2/freetype']
--    )
--    #libdirs = ['/usr/local/lib', '/usr/X11/lib', '/opt/local/lib']
--    libdirs = ['/usr/local/lib', '/opt/local/lib', '/opt/homebrew/lib']
-+    incdirs = @buildinputs_include@
-+    libdirs = @buildinputs_lib@
- 
-     for d in DEPS:
-         if isinstance(d, (list, tuple)):
-diff --git a/buildconfig/config_unix.py b/buildconfig/config_unix.py
-index 3eba5b5c..53cc6233 100644
---- a/buildconfig/config_unix.py
-+++ b/buildconfig/config_unix.py
-@@ -240,11 +240,8 @@ def main(auto_config=False):
-     if not DEPS[0].found:
-         raise RuntimeError('Unable to run "sdl-config". Please make sure a development version of SDL is installed.')
- 
--    incdirs = []
--    libdirs = []
--    for extrabase in extrabases:
--        incdirs += [extrabase + d for d in origincdirs]
--        libdirs += [extrabase + d for d in origlibdirs]
-+    incdirs = @buildinputs_include@
-+    libdirs = @buildinputs_lib@
- 
-     for arg in DEPS[0].cflags.split():
-         if arg[:2] == '-I':
diff --git a/pkgs/development/python-modules/pygame/skip-mixer-test.patch b/pkgs/development/python-modules/pygame/skip-mixer-test.patch
deleted file mode 100644
index 3a316ca41c50..000000000000
--- a/pkgs/development/python-modules/pygame/skip-mixer-test.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/test/mixer_test.py b/test/mixer_test.py
-index 0b11c5a3..2d5b2cd5 100644
---- a/test/mixer_test.py
-+++ b/test/mixer_test.py
-@@ -809,6 +809,7 @@ class ChannelTypeTest(unittest.TestCase):
-         with self.assertRaisesRegex(pygame.error, "mixer not initialized"):
-             channel.unpause()
- 
-+    @unittest.skip("call to get_busy() returns true")
-     def test_queue(self):
-         """
-         Ensure the Channel.queue() works correctly
diff --git a/pkgs/development/python-modules/pygame/skip-rle-tests.patch b/pkgs/development/python-modules/pygame/skip-rle-tests.patch
deleted file mode 100644
index 5f9c6be928d4..000000000000
--- a/pkgs/development/python-modules/pygame/skip-rle-tests.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/test/surface_test.py b/test/surface_test.py
-index b1147d27..c7ba2928 100644
---- a/test/surface_test.py
-+++ b/test/surface_test.py
-@@ -346,6 +346,7 @@ class SurfaceTypeTest(unittest.TestCase):
-         finally:
-             pygame.display.quit()
- 
-+    @unittest.skipIf(True, "https://github.com/libsdl-org/SDL/pull/14429")
-     def test_solarwolf_rle_usage_2(self):
-         """Test for RLE status after setting alpha"""
- 
-@@ -377,6 +378,7 @@ class SurfaceTypeTest(unittest.TestCase):
-         finally:
-             pygame.display.quit()
- 
-+    @unittest.skipIf(True, "https://github.com/libsdl-org/SDL/issues/14424")
-     def test_set_alpha__set_colorkey_rle(self):
-         pygame.display.init()
-         try:
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de97391232de..4d8c1e9ae2e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13439,12 +13439,14 @@ self: super: with self; {
 
   pygal = callPackage ../development/python-modules/pygal { };
 
-  pygame = callPackage ../development/python-modules/pygame { };
+  pygame = pygame-original;
 
   pygame-ce = callPackage ../development/python-modules/pygame-ce { };
 
   pygame-gui = callPackage ../development/python-modules/pygame-gui { };
 
+  pygame-original = callPackage ../development/python-modules/pygame-original { };
+
   pygame-sdl2 = callPackage ../development/python-modules/pygame-sdl2 { };
 
   pygatt = callPackage ../development/python-modules/pygatt { };
