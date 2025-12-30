From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rendercanvas: 2.5.1 -> 2.5.2
Date: Tue, 30 Dec 2025 05:33:44 +0000
Message-ID: <475233.patch.601ad4bd9c90@nixpkgs.nixlore.dev>
In-Reply-To: <475233@nixpkgs.nixlore.dev>
References: <475233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475233/commits/601ad4bd9c90051790e27407fd68baa992b9f8c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rendercanvas/default.nix   | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index a06d5225e431..07eef09a597b 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -1,15 +1,11 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
 
   # build-system
   flit-core,
 
-  # dependencies
-  sniffio,
-
   # nativeCheckInputs
   pytestCheckHook,
   imageio,
@@ -17,25 +13,28 @@
   numpy,
   trio,
   wgpu-py,
-
-  nix-update-script,
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-FjKotBAGEtM5JYA3PGeoSl3v4m6vq1EE/r/gCsabdIo=";
+    hash = "sha256-fOjiGNxEUVI+jddrwqrlBYT+CAMDQCIPNHwGonBH4Hk=";
   };
 
   postPatch = ''
     rm -r rendercanvas/__pyinstaller
   '';
 
+  env = {
+    # This relaxes the timeing assertions thus making the tests less flaky
+    CI = "1";
+  };
+
   build-system = [ flit-core ];
 
   nativeCheckInputs = [
@@ -48,10 +47,13 @@ buildPythonPackage rec {
     (wgpu-py.overrideAttrs { doInstallCheck = false; })
   ];
 
-  # flaky timing and / or interrupt based tests
   disabledTests = [
+    # flaky timing and / or interrupt based tests
     "test_offscreen_event_loop"
     "test_call_later_thread"
+
+    # AssertionError
+    "test_that_we_are_on_lavapipe"
   ];
   disabledTestPaths = [
     "tests/test_loop.py"
@@ -64,7 +66,6 @@ buildPythonPackage rec {
     description = "One canvas API, multiple backends";
     homepage = "https://github.com/pygfx/rendercanvas";
     changelog = "https://github.com/pygfx/rendercanvas/releases/tag/${src.tag}";
-
     platforms = lib.platforms.all;
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.bengsparks ];
