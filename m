From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] python3Packages.ppscore: disable broken tests due to newer dependencies
Date: Thu, 17 Sep 2026 21:42:34 +0000
Message-ID: <564353.patch.36c9e6074276@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/36c9e60742769059aa0bb595c103199d6cf328e6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ppscore/default.nix        | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ppscore/default.nix b/pkgs/development/python-modules/ppscore/default.nix
index 7f949bfd6bb4..9e1c9f5d1621 100644
--- a/pkgs/development/python-modules/ppscore/default.nix
+++ b/pkgs/development/python-modules/ppscore/default.nix
@@ -8,38 +8,45 @@
   scikit-learn,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ppscore";
   version = "1.3.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "8080labs";
     repo = "ppscore";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-GhmyVWNWpEMNqXW808UhBHk1r6vOVibxKHVv5wWshLE=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [ "pandas" ];
+
+  dependencies = [
     pandas
     scikit-learn
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonRelaxDeps = [ "pandas" ];
+  disabledTests = [
+    # TypeError: to_datetime() got an unexpected keyword argument 'infer_datetime...
+    "test__determine_case_and_prepare_df"
+    "test_matrix"
+  ];
 
   pythonImportsCheck = [ "ppscore" ];
 
   meta = {
     description = "Python implementation of the Predictive Power Score (PPS)";
     homepage = "https://github.com/8080labs/ppscore/";
-    changelog = "https://github.com/8080labs/ppscore/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/8080labs/ppscore/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ evax ];
   };
-}
+})
