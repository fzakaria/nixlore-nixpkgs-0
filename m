From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pepit: cleanup, skip failing tests
Date: Mon, 31 Aug 2026 07:01:23 +0000
Message-ID: <558267.patch.53dab1e7344e@nixpkgs.nixlore.dev>
In-Reply-To: <558267@nixpkgs.nixlore.dev>
References: <558267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558267/commits/53dab1e7344e2466606fa5e8b56db5395085403e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pepit/default.nix          | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pepit/default.nix b/pkgs/development/python-modules/pepit/default.nix
index 9326ceb91816..0d989b15929a 100644
--- a/pkgs/development/python-modules/pepit/default.nix
+++ b/pkgs/development/python-modules/pepit/default.nix
@@ -2,30 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   cvxpy,
   numpy,
   pandas,
   scipy,
   matplotlib,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pepit";
   version = "0.5.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "PerformanceEstimation";
     repo = "PEPit";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-PCWYfJ1h4P0X4KLNdIivLrPVAR7205K1Ii5ROuGHULo=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "{{VERSION_PLACEHOLDER}}" "${version}"
+      --replace-fail "{{VERSION_PLACEHOLDER}}" "${finalAttrs.version}"
   '';
 
   build-system = [
@@ -44,15 +51,20 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "PEPit"
+  # Fail since scs 3.3.0, which returns `optimal_inaccurate` where it used to return `optimal`.
+  disabledTests = [
+    "test_cyclic_coordinate_descent"
+    "test_gradient_descent_lc"
+    "test_inexact_gradient"
   ];
 
+  pythonImportsCheck = [ "PEPit" ];
+
   meta = {
     description = "Performance Estimation in Python";
-    changelog = "https://pepit.readthedocs.io/en/latest/whatsnew/${version}.html";
+    changelog = "https://pepit.readthedocs.io/en/latest/whatsnew/${finalAttrs.version}.html";
     homepage = "https://pepit.readthedocs.io/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ wegank ];
   };
-}
+})
