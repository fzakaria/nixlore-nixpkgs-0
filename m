From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] jasper: enable MinGW
Date: Thu, 08 Jan 2026 16:06:57 +0000
Message-ID: <478115.patch.70c1e9b3c86c@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/70c1e9b3c86cc054e2e6b0cf3900dc434bff1f7e
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow Windows in meta.platforms
- Disable OpenGL on MinGW (avoid freeglut/libGL)
- Apply MSYS2 patches:
  - 001: CMake math check + SOVERSION for import libs
  - 004: DLL exports for JP2 codec internals
  - 005: L_tmpnam buffer overflow fix for non-UCRT MinGW
- Needed for Qt6 JPEG-2000 plugin on MinGW
Refs: MSYS2 mingw-w64-jasper.
---
 pkgs/by-name/ja/jasper/001-mingw-cmake.patch  | 29 +++++++++++++++++++
 .../ja/jasper/004-jasper-exports.patch        | 28 ++++++++++++++++++
 ...-fix-filename-buffer-overflow-msvcrt.patch | 15 ++++++++++
 pkgs/by-name/ja/jasper/package.nix            | 14 ++++++---
 4 files changed, 82 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ja/jasper/001-mingw-cmake.patch
 create mode 100644 pkgs/by-name/ja/jasper/004-jasper-exports.patch
 create mode 100644 pkgs/by-name/ja/jasper/005-fix-filename-buffer-overflow-msvcrt.patch

diff --git a/pkgs/by-name/ja/jasper/001-mingw-cmake.patch b/pkgs/by-name/ja/jasper/001-mingw-cmake.patch
new file mode 100644
index 000000000000..fb91c633cf99
--- /dev/null
+++ b/pkgs/by-name/ja/jasper/001-mingw-cmake.patch
@@ -0,0 +1,29 @@
+diff -u a/CMakeLists.txt b/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -805,9 +805,11 @@
+ # Check for the Math library.
+ ################################################################################
+ 
++if(NOT WIN32)
+ find_library(MATH_LIBRARY m)
+ if(NOT MATH_LIBRARY)
+ 	set(MATH_LIBRARY "")
+ endif()
++endif()
+ 
+ ################################################################################
+ # Perform shared library setup.
+diff -u a/src/libjasper/CMakeLists.txt b/src/libjasper/CMakeLists.txt
+--- a/src/libjasper/CMakeLists.txt
++++ b/src/libjasper/CMakeLists.txt
+@@ -196,7 +196,7 @@
+ 	target_compile_definitions(libjasper PRIVATE _CRT_NONSTDC_NO_DEPRECATE)
+ endif()
+ 
+-if(UNIX)
++if(UNIX OR MINGW)
+ 	set_target_properties(libjasper PROPERTIES
+ 	  VERSION ${JAS_SO_NAME} SOVERSION ${JAS_SO_VERSION})
+ endif()
+
diff --git a/pkgs/by-name/ja/jasper/004-jasper-exports.patch b/pkgs/by-name/ja/jasper/004-jasper-exports.patch
new file mode 100644
index 000000000000..07c0bf65cd9c
--- /dev/null
+++ b/pkgs/by-name/ja/jasper/004-jasper-exports.patch
@@ -0,0 +1,28 @@
+diff -u a/src/libjasper/jp2/jp2_cod.h b/src/libjasper/jp2/jp2_cod.h
+--- a/src/libjasper/jp2/jp2_cod.h
++++ b/src/libjasper/jp2/jp2_cod.h
+@@ -285,10 +285,10 @@
+ /******************************************************************************\
+ * Box class.
+ \******************************************************************************/
+ 
+-jp2_box_t *jp2_box_create(int type);
+-void jp2_box_destroy(jp2_box_t *box);
+-jp2_box_t *jp2_box_get(jas_stream_t *in);
+-int jp2_box_put(jp2_box_t *box, jas_stream_t *out);
++JAS_DLLEXPORT jp2_box_t *jp2_box_create(int type);
++JAS_DLLEXPORT void jp2_box_destroy(jp2_box_t *box);
++JAS_DLLEXPORT jp2_box_t *jp2_box_get(jas_stream_t *in);
++JAS_DLLEXPORT int jp2_box_put(jp2_box_t *box, jas_stream_t *out);
+ 
+ JAS_ATTRIBUTE_CONST
+@@ -320,7 +320,7 @@
+ #define ICC_CS_RGB	0x52474220
+ #define ICC_CS_YCBCR	0x59436272
+ #define ICC_CS_GRAY	0x47524159
+ 
+-const jp2_cdefchan_t *jp2_cdef_lookup(jp2_cdef_t *cdef, int channo);
++JAS_DLLEXPORT const jp2_cdefchan_t *jp2_cdef_lookup(jp2_cdef_t *cdef, int channo);
+ 
+ #endif
+
diff --git a/pkgs/by-name/ja/jasper/005-fix-filename-buffer-overflow-msvcrt.patch b/pkgs/by-name/ja/jasper/005-fix-filename-buffer-overflow-msvcrt.patch
new file mode 100644
index 000000000000..46cd4cae23f9
--- /dev/null
+++ b/pkgs/by-name/ja/jasper/005-fix-filename-buffer-overflow-msvcrt.patch
@@ -0,0 +1,15 @@
+diff -u a/src/libjasper/include/jasper/jas_stream.h b/src/libjasper/include/jasper/jas_stream.h
+--- a/src/libjasper/include/jasper/jas_stream.h
++++ b/src/libjasper/include/jasper/jas_stream.h
+@@ -254,6 +254,10 @@
+ typedef struct {
+ 	int fd;
+ 	int flags;
++#ifndef _UCRT
++#undef L_tmpnam
++#define L_tmpnam FILENAME_MAX
++#endif
+ #if defined(JAS_WASI_LIBC)
+ #define L_tmpnam 4096
+ #endif
+
diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
index 90972a50e03d..da27f2cd310b 100644
--- a/pkgs/by-name/ja/jasper/package.nix
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -8,9 +8,9 @@
   libjpeg,
   pkg-config,
   stdenv,
-  enableHEIFCodec ? true,
+  enableHEIFCodec ? stdenv.hostPlatform.isUnix,
   enableJPGCodec ? true,
-  enableOpenGL ? true,
+  enableOpenGL ? stdenv.hostPlatform.isUnix,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    ./001-mingw-cmake.patch
+    ./004-jasper-exports.patch
+    ./005-fix-filename-buffer-overflow-msvcrt.patch
+  ];
+
   buildInputs = [
   ]
   ++ lib.optionals enableHEIFCodec [
@@ -45,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableJPGCodec [
     libjpeg
   ]
-  ++ lib.optionals enableOpenGL [
+  ++ lib.optionals (enableOpenGL && stdenv.hostPlatform.isUnix) [
     libglut
     libGL
   ];
@@ -96,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     mainProgram = "jasper";
     maintainers = [ ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
 # TODO: investigate opengl support
