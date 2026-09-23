From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.saiph: 2.0.8 -> 3.0.1
Date: Wed, 23 Sep 2026 19:17:53 +0000
Message-ID: <566295.patch.122950c5fb16@nixpkgs.nixlore.dev>
In-Reply-To: <566295@nixpkgs.nixlore.dev>
References: <566295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566295/commits/122950c5fb16e3756eeb1cde2a60961b233f8ebe
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/saiph/default.nix          | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/saiph/default.nix b/pkgs/development/python-modules/saiph/default.nix
index 7e809c6e20a6..14983c27c9ca 100644
--- a/pkgs/development/python-modules/saiph/default.nix
+++ b/pkgs/development/python-modules/saiph/default.nix
@@ -6,6 +6,7 @@
   pytestCheckHook,
   doubles,
   msgspec,
+  matplotlib,
   numpy,
   pandas,
   pydantic,
@@ -14,26 +15,26 @@
   toolz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "saiph";
-  version = "2.0.8";
+  version = "3.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "octopize";
     repo = "saiph";
-    tag = "saiph-v${version}";
-    hash = "sha256-3KcCiGgcJ+1WLQPvxDJyGrn8TEiBVIh/9TsCMkku3ls=";
+    tag = "saiph-v${finalAttrs.version}";
+    hash = "sha256-e41fa0C3ZT8mg+oHLU6VsQKgnCh59uO3bksO46A4t1M=";
   };
 
-  pyproject = true;
-
   build-system = [
     hatchling
   ];
 
   dependencies = [
-    doubles
     msgspec
+    matplotlib
     numpy
     pandas
     pydantic
@@ -42,16 +43,22 @@ buildPythonPackage rec {
     toolz
   ];
 
-  # No need for benchmarks
-  disabledTests = [
-    "benchmark_test.py"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
+    doubles
   ];
 
-  pythonRelaxDeps = true;
+  disabledTests = [
+    # No need for benchmarks
+    "benchmark_test.py"
+
+    # pluggy.PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
+    "test_encode_decode_model"
+    "test_fit_mix"
+    "test_var_cor"
+    "test_var_ratio"
+    "test_get_variable_contributions"
+  ];
 
   pythonImportsCheck = [
     "saiph"
@@ -63,4 +70,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ b-rodrigues ];
   };
-}
+})
