From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 25.3.0 -> 25.3.1
Date: Thu, 04 Dec 2025 08:04:41 +0000
Message-ID: <467760.patch.199edfb6439b@nixpkgs.nixlore.dev>
In-Reply-To: <467760@nixpkgs.nixlore.dev>
References: <467760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467760/commits/199edfb6439b741b4febfdc2f68c6114c0df2552
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/common.nix    |  4 +--
 pkgs/development/libraries/mesa/darwin.nix    |  5 ---
 .../libraries/mesa/fix-darwin-build.patch     | 34 -------------------
 3 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/libraries/mesa/fix-darwin-build.patch

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index c3d91831ad7d..3baf30be2a1a 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "25.3.0";
+  version = "25.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-MviXDRAbCEXM9dIzD94/CM0bjlF4zCJUVE91Xst/uII=";
+    hash = "sha256-ESaVKbAieCQcSs4WHyajSpBUWcHrldveXcb9PO63XWc=";
   };
 
   meta = {
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index e99d86cd5489..ae83293ff650 100644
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
