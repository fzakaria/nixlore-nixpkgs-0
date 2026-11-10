From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coin3d: disable runtime linking
Date: Tue, 10 Nov 2026 09:27:34 +0000
Message-ID: <586015.patch.de62772a8055@nixpkgs.nixlore.dev>
In-Reply-To: <586015@nixpkgs.nixlore.dev>
References: <586015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586015/commits/de62772a80551f79132ee30e49ed847bd0542ec6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runtime linking causes issues with certain unicode characters for freetype/fontconfig.
While here, fix all the other knobs coin3d exposes [1].
SpiderMonkey has been explicitly disabled: I do not see any good reason to
link in a browser by default until someone actually has a use case for this.
simage has not been declared to link at runtime, because we do not have it packaged in nixpkgs.

As opposed to #580217, this should just work on darwin, and is more robust.

supersedes #580217

[1] https://github.com/coin3d/coin/blob/31a4ea1bbd1974616e6e25a9f3c2adf0de8bb642/CMakeLists.txt#L105-L112
---
 pkgs/by-name/co/coin3d/package.nix        | 38 ++++++++++++++++++++++-
 pkgs/by-name/co/coin3d/set-have-glu.patch | 13 ++++++++
 2 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/coin3d/set-have-glu.patch

diff --git a/pkgs/by-name/co/coin3d/package.nix b/pkgs/by-name/co/coin3d/package.nix
index e6631df9b49d..53ddd4675f9a 100644
--- a/pkgs/by-name/co/coin3d/package.nix
+++ b/pkgs/by-name/co/coin3d/package.nix
@@ -2,12 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   boost,
   cmake,
   libGL,
   libGLU,
   libx11,
   expat,
+  freetype,
+  fontconfig,
+  openal,
+  bzip2,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +27,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Zymizcj+HeNgvvuuIoIHf03I0suOyWGOBIqvnjx5qyw=";
   };
 
+  patches = [
+    (fetchpatch {
+      # remove next release
+      # fixes fontconfig linking for FONTCONFIG_RUNTIME_LINKING=OFF
+      url = "https://github.com/coin3d/coin/commit/fbd7ad614b06e0ab60dacd976ded0d8a6dd9f0fb.patch";
+      hash = "sha256-uS1UGwwy5FW7GKu5Vd/icW16uOBxigZIhLtYUK3gQzQ=";
+    })
+    # cmake doesn't actually set HAVE_GLU if EGL is enabled
+    # fixing that, it also checks for the wrong spelling
+    # Upstream doesn't run into this issue as HAVE_GLU is ignored if glu is loaded via dlopen,
+    # as is the default configuration. We disable dlopen here though.
+    # https://github.com/coin3d/coin/pull/847
+    ./set-have-glu.patch
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
@@ -28,11 +49,26 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     expat
+    freetype
+    fontconfig
+    openal
+    bzip2
+    zlib
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libx11;
 
   cmakeFlags = [
-    (lib.cmakeBool "USE_EXTERNAL_EXPAT" true)
+    (lib.cmakeBool "USE_EXTERNAL_EXPAT" true) # don't use vendored expat. Vendored is 2.2.10, which has various security issues.
+    (lib.cmakeBool "COIN_HAVE_JAVASCRIPT" false) # don't pull in spidermonkey
+
+    # don't rely on dlopen for a bunch of stuff
+    # this allows us to not mess around with rpath, instead properly linking these libraries
+    (lib.cmakeBool "FREETYPE_RUNTIME_LINKING" false)
+    (lib.cmakeBool "FONTCONFIG_RUNTIME_LINKING" false)
+    (lib.cmakeBool "LIBBZIP2_RUNTIME_LINKING" false)
+    (lib.cmakeBool "OPENAL_RUNTIME_LINKING" false)
+    (lib.cmakeBool "ZLIB_RUNTIME_LINKING" false)
+    (lib.cmakeBool "GLU_RUNTIME_LINKING" false)
   ];
 
   meta = {
diff --git a/pkgs/by-name/co/coin3d/set-have-glu.patch b/pkgs/by-name/co/coin3d/set-have-glu.patch
new file mode 100644
index 000000000000..1a9c2513d886
--- /dev/null
+++ b/pkgs/by-name/co/coin3d/set-have-glu.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 03097296dd..8d9891eaa9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -301,7 +301,7 @@ else()
+     else()
+       list(APPEND COIN_TARGET_LINK_LIBRARIES_GL OpenGL::GL)
+     endif()
+-    if(OpenGL_GLU_FOUND AND NOT COIN_BUILD_EGL)
++    if(OPENGL_GLU_FOUND)
+       set(HAVE_GLU 1)
+       if (NOT TARGET OpenGL::GLU)
+         list(APPEND COIN_TARGET_INCLUDE_DIRECTORIES ${OPENGL_INCLUDE_DIR})
