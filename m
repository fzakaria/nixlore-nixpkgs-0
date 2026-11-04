From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.whenever: 0.10.5 -> 0.11.0
Date: Wed, 04 Nov 2026 00:25:37 +0000
Message-ID: <582922.patch.acb5e4ff7c42@nixpkgs.nixlore.dev>
In-Reply-To: <582922@nixpkgs.nixlore.dev>
References: <582922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582922/commits/acb5e4ff7c421b6cc991d48fd3d106cf5c7ca8dd
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the test suite, which needed pytest-order plus the new benchmarks path,
and add the test dependencies it gained.

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/whenever/default.nix       | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
index 7767a5601904..36be3ece0770 100644
--- a/pkgs/development/python-modules/whenever/default.nix
+++ b/pkgs/development/python-modules/whenever/default.nix
@@ -11,6 +11,7 @@
   setuptools-rust,
   pytestCheckHook,
   pytest-mypy-plugins,
+  pytest-order,
   hypothesis,
   freezegun,
   time-machine,
@@ -19,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "whenever";
-  version = "0.10.5";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ariebovenberg";
     repo = "whenever";
     tag = version;
-    hash = "sha256-axysocowBamYcNZ9IS58SefSltWC8mdO1Ovf65vMxTk=";
+    hash = "sha256-oSrHu2DicPWg1x1hpq1vHhVQ/3Fsc17zNMuwsGAYo/E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -49,6 +50,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mypy-plugins
+    pytest-order
     # pytest-benchmark # developer sanity check, should not block distribution
     hypothesis
     freezegun
@@ -56,18 +58,17 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # benchmarks
-    "benchmarks/python/test_date.py"
-    "benchmarks/python/test_instant.py"
-    "benchmarks/python/test_local_datetime.py"
-    "benchmarks/python/test_zoned_datetime.py"
+    # benchmarks need pytest-benchmark, a developer sanity check only
+    "benchmarks"
   ];
 
-  pythonImportsCheck = [ "whenever" ];
+  disabledTests = [
+    # runs `python -I`, which ignores the test PYTHONPATH, so `whenever` is not
+    # importable in the sandbox
+    "test_import_does_not_load_typing_extensions"
+  ];
 
-  # a bunch of failures, including an assumption of what the timezone on the host is
-  # TODO: try enabling on bump
-  doCheck = false;
+  pythonImportsCheck = [ "whenever" ];
 
   passthru.updateScript = nix-update-script { };
 
