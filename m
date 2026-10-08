From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.rendercanvas: 2.5.2 -> 2.7.2
Date: Thu, 08 Oct 2026 05:40:36 +0000
Message-ID: <571616.patch.1dc692d028ae@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616/commits/1dc692d028ae782f90efb8e0bfbc640a8dc390d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pygfx/rendercanvas/releases/tag/v2.6.0
https://github.com/pygfx/rendercanvas/releases/tag/v2.6.1
https://github.com/pygfx/rendercanvas/releases/tag/v2.6.2
https://github.com/pygfx/rendercanvas/releases/tag/v2.6.3
https://github.com/pygfx/rendercanvas/releases/tag/v2.7.0
https://github.com/pygfx/rendercanvas/releases/tag/v2.7.2
---
 .../python-modules/rendercanvas/default.nix      | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index 32558761d2d9..d048419cbee9 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -6,24 +6,26 @@
   # build-system
   flit-core,
 
+  # dependencies
+  numpy,
+
   # nativeCheckInputs
   pytestCheckHook,
   imageio,
   glfw,
-  numpy,
   trio,
   wgpu,
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.5.2";
+  version = "2.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-fOjiGNxEUVI+jddrwqrlBYT+CAMDQCIPNHwGonBH4Hk=";
+    hash = "sha256-ht9oFB1pQu+NGQ7CIE+5iWM6NSd8gpgrSgeclGDZJDs=";
   };
 
   postPatch = ''
@@ -37,6 +39,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  dependencies = [ numpy ];
+
   nativeCheckInputs = [
     pytestCheckHook
     glfw
@@ -54,6 +58,12 @@ buildPythonPackage rec {
 
     # AssertionError
     "test_that_we_are_on_lavapipe"
+
+    # assert ('jpeg' in 'image/png')
+    "test_encode_array"
+
+    # encode_jpeg() needs simplejpeg but it is not installed.
+    "test_encode_jpeg"
   ];
   disabledTestPaths = [
     "tests/test_loop.py"
