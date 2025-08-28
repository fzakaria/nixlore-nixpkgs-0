From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.skops: update formatting
Date: Thu, 28 Aug 2025 08:06:02 +0000
Message-ID: <437831.patch.dc881d34786a@nixpkgs.nixlore.dev>
In-Reply-To: <437831@nixpkgs.nixlore.dev>
References: <437831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437831/commits/dc881d34786a10f9a4f1af65ae062b4857c16ac0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skops/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index 2f6045014129..ed6cf8b9c555 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -50,16 +50,20 @@ buildPythonPackage rec {
     pyyaml
     streamlit
   ];
+
   optional-dependencies = {
     rich = [ rich ];
-  };  
+  };
+
   enabledTestPaths = [ "skops" ];
+
   disabledTests = [
     # flaky
     "test_base_case_works_as_expected"
     # fairlearn is not available in nixpkgs
     "TestAddFairlearnMetricFrame"
   ];
+
   disabledTestPaths = [
     # minor output formatting issue
     "skops/card/_model_card.py"
@@ -68,19 +72,21 @@ buildPythonPackage rec {
     # Segfaults on darwin
     "skops/io/tests/test_persist.py"
   ];
+
   pytestFlags = [
     # Warning from scipy.optimize in skops/io/tests/test_persist.py::test_dump_and_load_with_file_wrapper
     # https://github.com/skops-dev/skops/issues/479
     "-Wignore::DeprecationWarning"
   ];
+
   pythonImportsCheck = [ "skops" ];
 
   meta = {
     description = "Library for saving/loading, sharing, and deploying scikit-learn based models";
-    mainProgram = "skops";
     homepage = "https://skops.readthedocs.io/en/stable";
     changelog = "https://github.com/skops-dev/skops/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.bcdarwin ];
+    mainProgram = "skops";
   };
 }
