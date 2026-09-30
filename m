From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kitty: 0.48.2->0.49.0
Date: Wed, 30 Sep 2026 02:54:07 +0000
Message-ID: <568476.patch.7762109ce3d4@nixpkgs.nixlore.dev>
In-Reply-To: <568476@nixpkgs.nixlore.dev>
References: <568476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568476/commits/7762109ce3d4e1055dff3d18d1a9d71b6ba7106b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ade74860ebdd31d4ede320aeeed168c774172cfa)
---
 .../ki/kitty/libxkbcommon-runtime-path.patch     | 16 ++++++++--------
 pkgs/by-name/ki/kitty/package.nix                | 10 +++++++---
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch b/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch
index aa7c5cedaeb1..f949ef87fa25 100644
--- a/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch
+++ b/pkgs/by-name/ki/kitty/libxkbcommon-runtime-path.patch
@@ -1,23 +1,23 @@
-diff --git a/kitty/key_names.py b/kitty/key_names.py
-index 1c4ce3487..00d767d45 100644
---- a/kitty/key_names.py
-+++ b/kitty/key_names.py
-@@ -59,17 +59,7 @@ if is_macos:
- else:
+diff --git i/kitty/key_names.py w/kitty/key_names.py
+index d496339..2a1d9bc 100644
+--- i/kitty/key_names.py
++++ w/kitty/key_names.py
+@@ -67,17 +67,7 @@ def get_key_name_lookup() -> LookupFunc:
      def load_libxkb_lookup() -> LookupFunc:
          import ctypes
+ 
 -        for suffix in ('.0', ''):
 -            with suppress(Exception):
 -                lib = ctypes.CDLL(f'libxkbcommon.so{suffix}')
 -                break
 -        else:
 -            from ctypes.util import find_library
+-
 -            lname = find_library('xkbcommon')
 -            if lname is None:
 -                raise RuntimeError('Failed to find libxkbcommon')
 -            lib = ctypes.CDLL(lname)
--
 +        lib = ctypes.CDLL('@libxkbcommon@')
+ 
          f = lib.xkb_keysym_from_name
          f.argtypes = [ctypes.c_char_p, ctypes.c_int]
-         f.restype = ctypes.c_int
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 74978c0f6060..bbcf968e2eaf 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -46,26 +46,27 @@
   makeBinaryWrapper,
   darwin,
   cairo,
+  shader-slang,
 }:
 
 with python3Packages;
 buildPythonApplication rec {
   pname = "kitty";
-  version = "0.48.2";
+  version = "0.49.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "kitty";
     tag = "v${version}";
-    hash = "sha256-qNgVPpvMm8Y/nbBjVvWVuZ954ZXIuWmXhldP3w8MBhU=";
+    hash = "sha256-C1roiJ+mAm8rEoG5VAQABYUq2FSFVuusNQ0PtLP0tPI=";
   };
 
   goModules =
     (buildGo126Module {
       pname = "kitty-go-modules";
       inherit src version;
-      vendorHash = "sha256-BZudfNfREwNrgalaimC5Lp+UIdFS+jHFLl9mEXcHYMI=";
+      vendorHash = "sha256-G+eaFOFMIIu2Qo5Mgr3ejwoYrYmNv3EIdEEraDPIdeY=";
     }).goModules;
 
   buildInputs = [
@@ -108,11 +109,13 @@ buildPythonApplication rec {
     sphinx
     furo
     sphinx-copybutton
+    sphinx-design
     sphinxext-opengraph
     sphinx-inline-tabs
     go_1_26
     fontconfig
     makeBinaryWrapper
+    shader-slang
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     imagemagick
@@ -294,6 +297,7 @@ buildPythonApplication rec {
       lib.makeBinPath [
         imagemagick
         ncurses.dev
+        shader-slang
       ]
     }"
 
