From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: dev-2026-05 -> dev-2026-07
Date: Sun, 14 Jun 2026 07:10:49 +0000
Message-ID: <531578.patch.4712424a888d@nixpkgs.nixlore.dev>
In-Reply-To: <531578@nixpkgs.nixlore.dev>
References: <531578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531578/commits/4712424a888d8e2a5409a0ff56caf5f9cdbabad8
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix         |   6 +-
 pkgs/by-name/od/odin/system-raylib.patch | 122 +++++++----------------
 2 files changed, 41 insertions(+), 87 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 2e4f6bdb0560..37c7e15c20ce 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
-  version = "dev-2026-05";
+  version = "dev-2026-07";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
     tag = finalAttrs.version;
-    hash = "sha256-fgN6Lz1CnUPXrmnQr+sPEfwSF/7y0+eZBX6TKFcFA50=";
+    hash = "sha256-pVCZB6YOk73tBGVE1i73JJG3z9SZNakFuMp4Kepqnvc=";
   };
 
   patches = [
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/build_settings.cpp \
       --replace-fail "arm64-apple-macosx" "arm64-apple-darwin"
 
-    rm -r vendor/raylib/{linux,macos,macos-arm64,wasm,windows}
+    rm -r vendor/raylib/{linux,macos,wasm,windows}
 
     patchShebangs --build build_odin.sh
   '';
diff --git a/pkgs/by-name/od/odin/system-raylib.patch b/pkgs/by-name/od/odin/system-raylib.patch
index 3bd5f848e384..9aa78b02b5e3 100644
--- a/pkgs/by-name/od/odin/system-raylib.patch
+++ b/pkgs/by-name/od/odin/system-raylib.patch
@@ -1,14 +1,11 @@
 diff --git a/vendor/raylib/raygui.odin b/vendor/raylib/raygui.odin
-index 559437a60..cd31fbe43 100644
+index b02fa4438..23e8704ed 100644
 --- a/vendor/raylib/raygui.odin
 +++ b/vendor/raylib/raygui.odin
-@@ -2,34 +2,7 @@ package raylib
- 
- import "core:c"
- 
--RAYGUI_SHARED :: #config(RAYGUI_SHARED, false)
--RAYGUI_WASM_LIB :: #config(RAYGUI_WASM_LIB, "wasm/libraygui.a")
--
+@@ -5,31 +5,7 @@ import "core:c"
+ RAYGUI_SHARED :: #config(RAYGUI_SHARED, false)
+ RAYGUI_WASM_LIB :: #config(RAYGUI_WASM_LIB, "wasm/libraygui.a")
+
 -when ODIN_OS == .Windows {
 -	foreign import lib {
 -		"windows/rayguidll.lib" when RAYGUI_SHARED else "windows/raygui.lib",
@@ -20,7 +17,7 @@ index 559437a60..cd31fbe43 100644
 -} else when ODIN_OS == .Darwin {
 -	when ODIN_ARCH == .arm64 {
 -		foreign import lib {
--			"macos-arm64/libraygui.dylib" when RAYGUI_SHARED else "macos-arm64/libraygui.a",
+-			"macos/libraygui-arm64.dylib" when RAYGUI_SHARED else "macos/libraygui-arm64.a",
 -		}
 -	} else {
 -		foreign import lib {
@@ -35,20 +32,17 @@ index 559437a60..cd31fbe43 100644
 -	foreign import lib "system:raygui"
 -}
 +foreign import lib "system:raygui"
- 
+
  RAYGUI_VERSION :: "4.0"
- 
+
 diff --git a/vendor/raylib/raylib.odin b/vendor/raylib/raylib.odin
-index b051f1885..9376dcc48 100644
+index 0a30fd72b..91a2b8bac 100644
 --- a/vendor/raylib/raylib.odin
 +++ b/vendor/raylib/raylib.odin
-@@ -97,42 +97,7 @@ MAX_MATERIAL_MAPS      :: #config(RAYLIB_MAX_MATERIAL_MAPS, 12)
- 
- #assert(size_of(rune) == size_of(c.int))
- 
--RAYLIB_SHARED :: #config(RAYLIB_SHARED, false)
--RAYLIB_WASM_LIB :: #config(RAYLIB_WASM_LIB, "wasm/libraylib.a")
--
+@@ -99,53 +99,7 @@ MAX_MATERIAL_MAPS      :: #config(RAYLIB_MAX_MATERIAL_MAPS, 12)
+ RAYLIB_SHARED :: #config(RAYLIB_SHARED, false)
+ RAYLIB_WASM_LIB :: #config(RAYLIB_WASM_LIB, "wasm/libraylib.web.a")
+
 -when ODIN_OS == .Windows {
 -	@(extra_linker_flags="/NODEFAULTLIB:" + ("msvcrt" when RAYLIB_SHARED else "libcmt"))
 -	foreign import lib {
@@ -59,18 +53,32 @@ index b051f1885..9376dcc48 100644
 -		"system:Shell32.lib",
 -	}
 -} else when ODIN_OS == .Linux  {
--	foreign import lib {
--		// Note(bumbread): I'm not sure why in `linux/` folder there are
--		// multiple copies of raylib.so, but since these bindings are for
--		// particular version of the library, I better specify it. Ideally,
--		// though, it's best specified in terms of major (.so.4)
--		"linux/libraylib.so.550" when RAYLIB_SHARED else "linux/libraylib.a",
--		"system:dl",
--		"system:pthread",
+-	when ODIN_ARCH == .arm64 {
+-		foreign import lib {
+-			// Note(bumbread): I'm not sure why in `linux/` folder there are
+-			// multiple copies of raylib.so, but since these bindings are for
+-			// particular version of the library, I better specify it. Ideally,
+-			// though, it's best specified in terms of major (.so.4)
+-			"linux-arm64/libraylib.so.600" when RAYLIB_SHARED else "linux-arm/libraylib.a",
+-			"system:dl",
+-			"system:pthread",
+-			"system:X11",
+-		}
+-	} else {
+-		foreign import lib {
+-			// Note(bumbread): I'm not sure why in `linux/` folder there are
+-			// multiple copies of raylib.so, but since these bindings are for
+-			// particular version of the library, I better specify it. Ideally,
+-			// though, it's best specified in terms of major (.so.4)
+-			"linux/libraylib.so.600" when RAYLIB_SHARED else "linux/libraylib.a",
+-			"system:dl",
+-			"system:pthread",
+-			"system:X11",
+-		}
 -	}
 -} else when ODIN_OS == .Darwin {
 -	foreign import lib {
--		"macos/libraylib.550.dylib" when RAYLIB_SHARED else "macos/libraylib.a",
+-		"macos/libraylib.600.dylib" when RAYLIB_SHARED else "macos/libraylib.a",
 -		"system:Cocoa.framework",
 -		"system:OpenGL.framework",
 -		"system:IOKit.framework",
@@ -83,60 +91,6 @@ index b051f1885..9376dcc48 100644
 -	foreign import lib "system:raylib"
 -}
 +foreign import lib "system:raylib"
- 
- VERSION_MAJOR :: 5
- VERSION_MINOR :: 5
-diff --git a/vendor/raylib/rlgl/rlgl.odin b/vendor/raylib/rlgl/rlgl.odin
-index 14a7cf5b0..a8e641220 100644
---- a/vendor/raylib/rlgl/rlgl.odin
-+++ b/vendor/raylib/rlgl/rlgl.odin
-@@ -112,47 +112,7 @@ import rl "../."
- 
- VERSION :: "5.0"
- 
--RAYLIB_SHARED :: #config(RAYLIB_SHARED, false)
--RAYLIB_WASM_LIB :: #config(RAYLIB_WASM_LIB, "../wasm/libraylib.a")
--
--// Note: We pull in the full raylib library. If you want a truly stand-alone rlgl, then:
--// - Compile a separate rlgl library and use that in the foreign import blocks below.
--// - Remove the `import rl "../."` line
--// - Copy the code from raylib.odin for any types we alias from that package (see PixelFormat etc)
--
--when ODIN_OS == .Windows {
--	@(extra_linker_flags="/NODEFAULTLIB:" + ("msvcrt" when RAYLIB_SHARED else "libcmt"))
--	foreign import lib {
--		"../windows/raylibdll.lib" when RAYLIB_SHARED else "../windows/raylib.lib" ,
--		"system:Winmm.lib",
--		"system:Gdi32.lib",
--		"system:User32.lib",
--		"system:Shell32.lib",
--	}
--} else when ODIN_OS == .Linux  {
--	foreign import lib {
--		// Note(bumbread): I'm not sure why in `linux/` folder there are
--		// multiple copies of raylib.so, but since these bindings are for
--		// particular version of the library, I better specify it. Ideally,
--		// though, it's best specified in terms of major (.so.4)
--		"../linux/libraylib.so.550" when RAYLIB_SHARED else "../linux/libraylib.a",
--		"system:dl",
--		"system:pthread",
--	}
--} else when ODIN_OS == .Darwin {
--	foreign import lib {
--		"../macos/libraylib.550.dylib" when RAYLIB_SHARED else "../macos/libraylib.a",
--		"system:Cocoa.framework",
--		"system:OpenGL.framework",
--		"system:IOKit.framework",
--	} 
--} else when ODIN_ARCH == .wasm32 || ODIN_ARCH == .wasm64p32 {
--	foreign import lib {
--		RAYLIB_WASM_LIB,
--	}
--} else {
--	foreign import lib "system:raylib"
--}
-+foreign import lib "system:raylib"
- 
- GRAPHICS_API_OPENGL_11  :: false
- GRAPHICS_API_OPENGL_21  :: true
 
+ VERSION_MAJOR :: 6
+ VERSION_MINOR :: 0
