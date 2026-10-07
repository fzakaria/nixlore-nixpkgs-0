From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.lifx-async: 5.6.0 -> 7.8.1
Date: Wed, 07 Oct 2026 16:30:34 +0000
Message-ID: <571402.patch.580ad50a038c@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/580ad50a038c55269bb3b56876b5c383bbe65590
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Djelibeybi/lifx-async/compare/v5.6.0...v7.8.1
---
 .../python-modules/lifx-async/default.nix        | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-async/default.nix b/pkgs/development/python-modules/lifx-async/default.nix
index c6560a4bbf00..de738cafb0a5 100644
--- a/pkgs/development/python-modules/lifx-async/default.nix
+++ b/pkgs/development/python-modules/lifx-async/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  coverage,
   fetchFromGitHub,
   hatchling,
   lifx-emulator-core,
@@ -9,20 +10,19 @@
   pytest-cov-stub,
   pytest-retry,
   pytest-timeout,
-  pytest-xdist,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-async";
-  version = "5.6.0";
+  version = "7.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MFXWleTbyrmw29s/s4j3ypRbL6g5/ibImrhuu25i8OA=";
+    hash = "sha256-GZZy58gRrR+D8plarDibdYyzBq68tz50RMRW/d9Pxm0=";
   };
 
   build-system = [ hatchling ];
@@ -30,16 +30,24 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    coverage # undocumented, indirect dependency of pytest-cov
     lifx-emulator-core
     pytest-asyncio
     pytest-benchmark
     pytest-cov-stub
     pytest-retry
     pytest-timeout
-    pytest-xdist
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # those tests require ruff formatter
+    "tests/test_products/test_product_generator.py::TestFormatGeneratedFiles::test_formats_generated_file_in_place"
+    "tests/test_protocol/test_protocol_generator.py::TestFormatGeneratedFiles::test_formats_generated_file_in_place"
+    "tests/test_theme/test_theme_generator.py::TestMainAtomicWrite::test_success_replaces_target_and_leaves_no_stray_file"
+    "tests/test_theme/test_theme_generator.py::TestMainAtomicWrite::test_generated_module_is_world_readable_under_any_umask"
+  ];
+
   pythonImportsCheck = [ "lifx" ];
 
   meta = {
