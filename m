From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.tic80: 0-unstable-2026-04-20 -> 0-unstable-2026-09-03
Date: Thu, 12 Nov 2026 11:38:46 +0000
Message-ID: <587149.patch.abe16fc03d93@nixpkgs.nixlore.dev>
In-Reply-To: <587149@nixpkgs.nixlore.dev>
References: <587149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587149/commits/abe16fc03d93349254c9df8f7c61e806f8fbfa23
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core is now built to bin/ instead of lib/. The updated TIC-80
also builds the script languages as plugins unless BUILD_STATIC is
set, which the libretro core never loads, so running any cart
segfaults. Use the same flags as upstream's libretro CI, which
builds statically with an explicit set of languages.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/tic80.nix       | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/tic80.nix b/pkgs/by-name/li/libretroPackages/cores/tic80.nix
index e0cb68c76cf1..d067be86ca3a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/tic80.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/tic80.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "tic80";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "tic-80";
-    rev = "cef5c5be6658106c9ca7a98b3e9a1e5e2ff30888";
-    hash = "sha256-rjfdqCf4CFZnTpaHcW3wVNc6cphr9GEpJAp541aW3PQ=";
+    rev = "14fd99edc29962778bc88d81773288ffc6e8aa53";
+    hash = "sha256-d1wTgIvnqWdlNnrwd5dw9Xy+6PVvyMOTV8AHEDdJAmc=";
     fetchSubmodules = true;
   };
 
@@ -24,13 +24,33 @@ mkLibretroCore {
 
   makefile = "Makefile";
 
+  # https://github.com/libretro/tic-80/blob/14fd99edc29962778bc88d81773288ffc6e8aa53/.gitlab-ci.yml#L12-L38
   cmakeFlags = with lib.strings; [
     (cmakeBool "BUILD_LIBRETRO" true)
     (cmakeBool "BUILD_DEMO_CARTS" false)
+    (cmakeBool "BUILD_EDITORS" false)
     (cmakeBool "BUILD_PRO" false)
     (cmakeBool "BUILD_PLAYER" false)
     (cmakeBool "BUILD_SDL" false)
     (cmakeBool "BUILD_SOKOL" false)
+    (cmakeBool "BUILD_TOOLS" false)
+    (cmakeBool "BUILD_TOUCH_INPUT" false)
+    # Link the script languages into the core; otherwise they are built as
+    # plugins the libretro core never loads, and running a cart segfaults
+    (cmakeBool "BUILD_STATIC" true)
+    (cmakeBool "BUILD_WITH_ALL" false)
+    (cmakeBool "BUILD_WITH_LUA" true)
+    (cmakeBool "BUILD_WITH_MOON" true)
+    (cmakeBool "BUILD_WITH_FENNEL" true)
+    (cmakeBool "BUILD_WITH_WREN" true)
+    (cmakeBool "BUILD_WITH_WASM" true)
+    (cmakeBool "BUILD_WITH_SQUIRREL" true)
+    (cmakeBool "BUILD_WITH_PYTHON" true)
+    (cmakeBool "BUILD_WITH_JS" true)
+    (cmakeBool "BUILD_WITH_JANET" false)
+    (cmakeBool "BUILD_WITH_RUBY" false)
+    (cmakeBool "BUILD_WITH_YUE" false)
+    (cmakeBool "BUILD_WITH_SCHEME" false)
     # Workaround the following error:
     # > CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
     # > Compatibility with CMake < 3.5 has been removed from CMake.
@@ -45,7 +65,7 @@ mkLibretroCore {
 
   preConfigure = "cd core";
 
-  postBuild = "cd lib";
+  postBuild = "cd bin";
 
   meta = {
     description = "Port of TIC-80 to libretro";
