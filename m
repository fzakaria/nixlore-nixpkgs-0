From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.magika: fix build on aarch64-linux by disabling tests
Date: Wed, 21 Jan 2026 09:52:17 +0000
Message-ID: <482225.patch.337e819fb4d1@nixpkgs.nixlore.dev>
In-Reply-To: <482225@nixpkgs.nixlore.dev>
References: <482225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482225/commits/337e819fb4d17abdcb728e361bad187417a74f31
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/magika/default.nix         | 29 ++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index 504063f6e12c..a1846e289f69 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -1,20 +1,30 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  click,
   fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  click,
   numpy,
   onnxruntime,
-  hatchling,
   python-dotenv,
   tabulate,
   tqdm,
+
+  # tests
   pytestCheckHook,
   dacite,
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+let
+  isNotAarch64Linux = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+in
+buildPythonPackage (finalAttrs: {
   pname = "magika";
   version = "1.0.1";
   pyproject = true;
@@ -23,7 +33,7 @@ buildPythonPackage rec {
   # Pypi tarball contains a pure python implementation of magika
   # while GitHub source requires compiling magika-cli
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-MT+Mv83Jp+VcJChicyMKJzK4mCXlipPeK1dlMTk7g5g=";
   };
 
@@ -63,14 +73,19 @@ buildPythonPackage rec {
     "test_magika_module_with_previously_missdetected_samples"
   ];
 
-  pythonImportsCheck = [ "magika" ];
+  # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+  # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+  #
+  # -> Skip all tests that require importing magika
+  pythonImportsCheck = lib.optionals isNotAarch64Linux [ "magika" ];
+  doCheck = isNotAarch64Linux;
 
   meta = {
     description = "Detect file content types with deep learning";
     homepage = "https://github.com/google/magika";
-    changelog = "https://github.com/google/magika/blob/python-v${version}/python/CHANGELOG.md";
+    changelog = "https://github.com/google/magika/blob/python-v${finalAttrs.version}/python/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mihaimaruseac ];
     mainProgram = "magika-python-client";
   };
-}
+})
