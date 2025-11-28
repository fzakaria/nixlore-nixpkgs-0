From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Revert "mesa: fix build on Darwin after 25.3"
Date: Fri, 28 Nov 2025 18:02:37 +0000
Message-ID: <466009.patch.7e2f15af8e34@nixpkgs.nixlore.dev>
In-Reply-To: <466009@nixpkgs.nixlore.dev>
References: <466009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466009/commits/7e2f15af8e34611dcc63d3a0aa020ab27e534d93
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d1b40fe8a2b22f2dd9d6d51777ff377d18ae8aa8.
---
 pkgs/development/libraries/mesa/darwin.nix    |  6 +---
 .../libraries/mesa/fix-darwin-build.patch     | 34 -------------------
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/libraries/mesa/fix-darwin-build.patch

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index e99d86cd5489..e19d1a0e44a4 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -25,11 +25,6 @@ stdenv.mkDerivation {
     meta
     ;
 
-  patches = [
-    # Backport of https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/38429
-    ./fix-darwin-build.patch
-  ];
-
   outputs = [
     "out"
     "dev"
@@ -63,6 +58,7 @@ stdenv.mkDerivation {
     "--sysconfdir=/etc"
     "--datadir=${placeholder "out"}/share"
     (lib.mesonEnable "glvnd" false)
+    (lib.mesonEnable "shared-glapi" true)
     (lib.mesonEnable "llvm" true)
   ];
 
diff --git a/pkgs/development/libraries/mesa/fix-darwin-build.patch b/pkgs/development/libraries/mesa/fix-darwin-build.patch
deleted file mode 100644
index e649bb9ccfde..000000000000
--- a/pkgs/development/libraries/mesa/fix-darwin-build.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/src/glx/apple/apple_cgl.c b/src/glx/apple/apple_cgl.c
-index 81b6730f8e29b3920216461858b98bcd3b7a870c..9bdfe555949482ddb6153ee926967ac5c04fe7c8 100644
---- a/src/glx/apple/apple_cgl.c
-+++ b/src/glx/apple/apple_cgl.c
-@@ -34,6 +34,7 @@
- 
- #include "apple_cgl.h"
- #include "apple_glx.h"
-+#include "util/os_misc.h"
- 
- #ifndef OPENGL_FRAMEWORK_PATH
- #define OPENGL_FRAMEWORK_PATH "/System/Library/Frameworks/OpenGL.framework/Versions/A/OpenGL"
-diff --git a/src/loader/loader.c b/src/loader/loader.c
-index d06a368c1bbff180fcc9432183db66398b75f4a3..0567beb3dee569895fbb36c7e7c3df34be8b32b7 100644
---- a/src/loader/loader.c
-+++ b/src/loader/loader.c
-@@ -139,6 +139,9 @@ iris_predicate(int fd, const char *driver)
- bool
- nouveau_zink_predicate(int fd, const char *driver)
- {
-+#ifndef HAVE_LIBDRM
-+   return true;
-+#else
-    /* Never load on nv proprietary driver */
-    if (!drm_fd_is_nouveau(fd))
-       return false;
-@@ -191,6 +194,7 @@ nouveau_zink_predicate(int fd, const char *driver)
-    if (!use_zink && !strcmp(driver, "nouveau"))
-       return true;
-    return false;
-+#endif
- }
- 
- 
