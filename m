From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: dev-2026-07a -> dev-2026-08
Date: Thu, 06 Aug 2026 17:01:18 +0000
Message-ID: <549934.patch.62e8e47412d7@nixpkgs.nixlore.dev>
In-Reply-To: <549934@nixpkgs.nixlore.dev>
References: <549934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549934/commits/62e8e47412d785a8018e8cc1cfdce45e90284b78
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix         | 13 ++++++++-----
 pkgs/by-name/od/odin/system-raylib.patch | 14 +++++++-------
 2 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 36d30594cbbc..4eb266665ef4 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2026-07a";
+  version = "dev-2026-09";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-sjL6mj2zfUVpiwkooTTBCVkPRoPWR7ci/hb9TYF+J/I=";
+    hash = "sha256-wJm7J1DU9XxUGrh4AKqHtDJEzxSSVKqOVKWEhckl94Q=";
   };
 
   patches = [
@@ -77,9 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
       } \
       --set-default ODIN_ROOT $out/share
 
-    make -C "$out/share/vendor/cgltf/src/"
-    make -C "$out/share/vendor/stb/src/"
-    make -C "$out/share/vendor/miniaudio/src/"
+    patchShebangs $out/share/vendor/
+
+    $out/share/vendor/cgltf/src/build_cgltf.sh
+    $out/share/vendor/stb/src/build_stb.sh
+    $out/share/vendor/miniaudio/src/build_miniaudio.sh
+    $out/share/vendor/kb_text_shape/src/build_unix.sh
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/od/odin/system-raylib.patch b/pkgs/by-name/od/odin/system-raylib.patch
index 9aa78b02b5e3..8600faddd004 100644
--- a/pkgs/by-name/od/odin/system-raylib.patch
+++ b/pkgs/by-name/od/odin/system-raylib.patch
@@ -5,7 +5,7 @@ index b02fa4438..23e8704ed 100644
 @@ -5,31 +5,7 @@ import "core:c"
  RAYGUI_SHARED :: #config(RAYGUI_SHARED, false)
  RAYGUI_WASM_LIB :: #config(RAYGUI_WASM_LIB, "wasm/libraygui.a")
-
+ 
 -when ODIN_OS == .Windows {
 -	foreign import lib {
 -		"windows/rayguidll.lib" when RAYGUI_SHARED else "windows/raygui.lib",
@@ -32,17 +32,17 @@ index b02fa4438..23e8704ed 100644
 -	foreign import lib "system:raygui"
 -}
 +foreign import lib "system:raygui"
-
+ 
  RAYGUI_VERSION :: "4.0"
-
+ 
 diff --git a/vendor/raylib/raylib.odin b/vendor/raylib/raylib.odin
-index 0a30fd72b..91a2b8bac 100644
+index 01235b6ec..3d1361945 100644
 --- a/vendor/raylib/raylib.odin
 +++ b/vendor/raylib/raylib.odin
 @@ -99,53 +99,7 @@ MAX_MATERIAL_MAPS      :: #config(RAYLIB_MAX_MATERIAL_MAPS, 12)
  RAYLIB_SHARED :: #config(RAYLIB_SHARED, false)
  RAYLIB_WASM_LIB :: #config(RAYLIB_WASM_LIB, "wasm/libraylib.web.a")
-
+ 
 -when ODIN_OS == .Windows {
 -	@(extra_linker_flags="/NODEFAULTLIB:" + ("msvcrt" when RAYLIB_SHARED else "libcmt"))
 -	foreign import lib {
@@ -59,7 +59,7 @@ index 0a30fd72b..91a2b8bac 100644
 -			// multiple copies of raylib.so, but since these bindings are for
 -			// particular version of the library, I better specify it. Ideally,
 -			// though, it's best specified in terms of major (.so.4)
--			"linux-arm64/libraylib.so.600" when RAYLIB_SHARED else "linux-arm/libraylib.a",
+-			"linux-arm64/libraylib.so.600" when RAYLIB_SHARED else "linux-arm64/libraylib.a",
 -			"system:dl",
 -			"system:pthread",
 -			"system:X11",
@@ -91,6 +91,6 @@ index 0a30fd72b..91a2b8bac 100644
 -	foreign import lib "system:raylib"
 -}
 +foreign import lib "system:raylib"
-
+ 
  VERSION_MAJOR :: 6
  VERSION_MINOR :: 0
