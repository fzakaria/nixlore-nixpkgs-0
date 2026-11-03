From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: dev-2026-10 -> dev-2026-11a
Date: Tue, 03 Nov 2026 19:13:12 +0000
Message-ID: <582797.patch.483a214a1f1c@nixpkgs.nixlore.dev>
In-Reply-To: <582797@nixpkgs.nixlore.dev>
References: <582797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582797/commits/483a214a1f1c10fba0928c731a0a9b7eeb105924
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/box2d-no-network.patch |  2 +-
 pkgs/by-name/od/odin/package.nix            |  8 ++++----
 pkgs/by-name/od/odin/system-raylib.patch    | 20 ++++++++++----------
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/od/odin/box2d-no-network.patch b/pkgs/by-name/od/odin/box2d-no-network.patch
index 3fc0906a9ad6..1b9fc3e7adf7 100644
--- a/pkgs/by-name/od/odin/box2d-no-network.patch
+++ b/pkgs/by-name/od/odin/box2d-no-network.patch
@@ -5,7 +5,7 @@ index 8d2a7c0..32edb9e 100755
 @@ -2,7 +2,6 @@
  set -eu
  
--VERSION="3.1.1"
+-VERSION="3.2.0"
 -RELEASE="https://github.com/erincatto/box2d/archive/refs/tags/v$VERSION.tar.gz"
 +VERSION="${BOX2D_VERSION:?}"
  
diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 0f7599cfeb7a..4fe772cee451 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -12,25 +12,25 @@
 
 let
   inherit (llvmPackages) stdenv;
-  box2dVersion = "3.1.1";
+  box2dVersion = "3.2.0";
   box2dTarball =
     if enableBox2d then
       fetchurl {
         url = "https://github.com/erincatto/box2d/archive/refs/tags/v${box2dVersion}.tar.gz";
-        hash = "sha256-+275FLUPQxLX2SGmAOq8EjGLs8VaC4wLkGCPpEiO8uQ=";
+        hash = "sha256-/+x0eyeiJnAW+NAkDWWMgtGH+yJx+g9p/L5T+8BnGA0=";
       }
     else
       null;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2026-10";
+  version = "dev-2026-11a";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-Y8Em52W3ntWXgnRiRAyhWv5Y6+3b/4bj2+TTIvtniYU=";
+    hash = "sha256-LzvPcA6CA0p9DZi1cuFUizDPkVODMZ0OC9/y+NAO0Kc=";
   };
 
   patches = [
diff --git a/pkgs/by-name/od/odin/system-raylib.patch b/pkgs/by-name/od/odin/system-raylib.patch
index 8600faddd004..c2c87a69aa27 100644
--- a/pkgs/by-name/od/odin/system-raylib.patch
+++ b/pkgs/by-name/od/odin/system-raylib.patch
@@ -2,7 +2,7 @@ diff --git a/vendor/raylib/raygui.odin b/vendor/raylib/raygui.odin
 index b02fa4438..23e8704ed 100644
 --- a/vendor/raylib/raygui.odin
 +++ b/vendor/raylib/raygui.odin
-@@ -5,31 +5,7 @@ import "core:c"
+@@ -5,30 +5,7 @@ import "core:c"
  RAYGUI_SHARED :: #config(RAYGUI_SHARED, false)
  RAYGUI_WASM_LIB :: #config(RAYGUI_WASM_LIB, "wasm/libraygui.a")
  
@@ -11,9 +11,8 @@ index b02fa4438..23e8704ed 100644
 -		"windows/rayguidll.lib" when RAYGUI_SHARED else "windows/raygui.lib",
 -	}
 -} else when ODIN_OS == .Linux  {
--	foreign import lib {
--		"linux/libraygui.so" when RAYGUI_SHARED else "linux/libraygui.a",
--	}
+-	// No raygui libs are shipped for Linux: they depend on the glibc of the machine that builds them.
+-	foreign import lib "system:raygui"
 -} else when ODIN_OS == .Darwin {
 -	when ODIN_ARCH == .arm64 {
 -		foreign import lib {
@@ -33,13 +32,13 @@ index b02fa4438..23e8704ed 100644
 -}
 +foreign import lib "system:raygui"
  
- RAYGUI_VERSION :: "4.0"
+ RAYGUI_VERSION :: "5.0"
  
 diff --git a/vendor/raylib/raylib.odin b/vendor/raylib/raylib.odin
 index 01235b6ec..3d1361945 100644
 --- a/vendor/raylib/raylib.odin
 +++ b/vendor/raylib/raylib.odin
-@@ -99,53 +99,7 @@ MAX_MATERIAL_MAPS      :: #config(RAYLIB_MAX_MATERIAL_MAPS, 12)
+@@ -99,54 +99,7 @@ MAX_MATERIAL_MAPS      :: #config(RAYLIB_MAX_MATERIAL_MAPS, 12)
  RAYLIB_SHARED :: #config(RAYLIB_SHARED, false)
  RAYLIB_WASM_LIB :: #config(RAYLIB_WASM_LIB, "wasm/libraylib.web.a")
  
@@ -59,7 +58,7 @@ index 01235b6ec..3d1361945 100644
 -			// multiple copies of raylib.so, but since these bindings are for
 -			// particular version of the library, I better specify it. Ideally,
 -			// though, it's best specified in terms of major (.so.4)
--			"linux-arm64/libraylib.so.600" when RAYLIB_SHARED else "linux-arm64/libraylib.a",
+-			"linux-arm64/libraylib.so.620" when RAYLIB_SHARED else "linux-arm64/libraylib.a",
 -			"system:dl",
 -			"system:pthread",
 -			"system:X11",
@@ -70,7 +69,7 @@ index 01235b6ec..3d1361945 100644
 -			// multiple copies of raylib.so, but since these bindings are for
 -			// particular version of the library, I better specify it. Ideally,
 -			// though, it's best specified in terms of major (.so.4)
--			"linux/libraylib.so.600" when RAYLIB_SHARED else "linux/libraylib.a",
+-			"linux/libraylib.so.620" when RAYLIB_SHARED else "linux/libraylib.a",
 -			"system:dl",
 -			"system:pthread",
 -			"system:X11",
@@ -78,10 +77,11 @@ index 01235b6ec..3d1361945 100644
 -	}
 -} else when ODIN_OS == .Darwin {
 -	foreign import lib {
--		"macos/libraylib.600.dylib" when RAYLIB_SHARED else "macos/libraylib.a",
+-		"macos/libraylib.620.dylib" when RAYLIB_SHARED else "macos/libraylib.a",
 -		"system:Cocoa.framework",
 -		"system:OpenGL.framework",
 -		"system:IOKit.framework",
+-		"system:QuartzCore.framework", // CAMetalLayer, used by raylib 6.2's GLFW
 -	}
 -} else when ODIN_ARCH == .wasm32 || ODIN_ARCH == .wasm64p32 {
 -	foreign import lib {
@@ -93,4 +93,4 @@ index 01235b6ec..3d1361945 100644
 +foreign import lib "system:raylib"
  
  VERSION_MAJOR :: 6
- VERSION_MINOR :: 0
+ VERSION_MINOR :: 2
