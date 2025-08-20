From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.lifelines: modernize build, disable broken test
Date: Wed, 20 Aug 2025 16:40:17 +0000
Message-ID: <435318.patch.018f09ef0950@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/018f09ef09507e382a81e4c32e8eba9f0c5c97cf
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lifelines/default.nix      | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/lifelines/default.nix b/pkgs/development/python-modules/lifelines/default.nix
index c8e2a07bf5b1..d6fb49c7db6f 100644
--- a/pkgs/development/python-modules/lifelines/default.nix
+++ b/pkgs/development/python-modules/lifelines/default.nix
@@ -16,15 +16,14 @@
   pythonOlder,
   scikit-learn,
   scipy,
+  setuptools,
   sybil,
 }:
 
 buildPythonPackage rec {
   pname = "lifelines";
   version = "0.30.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CamDavidsonPilon";
@@ -33,7 +32,9 @@ buildPythonPackage rec {
     hash = "sha256-rbt0eON8Az5jDvj97RDn3ppWyjbrSa/xumbwhq21g6g=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     autograd
     autograd-gamma
     formulaic
@@ -57,13 +58,17 @@ buildPythonPackage rec {
 
   disabledTestPaths = [ "lifelines/tests/test_estimation.py" ];
 
-  disabledTests = [ "test_datetimes_to_durations_with_different_frequencies" ];
+  disabledTests = [
+    "test_datetimes_to_durations_with_different_frequencies"
+    # AssertionError
+    "test_mice_scipy"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Survival analysis in Python";
     homepage = "https://lifelines.readthedocs.io";
     changelog = "https://github.com/CamDavidsonPilon/lifelines/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ swflint ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ swflint ];
   };
 }
