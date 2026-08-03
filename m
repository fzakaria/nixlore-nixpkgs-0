From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-crontab: modernize
Date: Mon, 03 Aug 2026 06:37:18 +0000
Message-ID: <548699.patch.09f1dc2791bd@nixpkgs.nixlore.dev>
In-Reply-To: <548699@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699/commits/09f1dc2791bd603c45155fcc26b003539d89bb7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-crontab/default.nix | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
index 9f29afbdaefe..1c166f925e0b 100644
--- a/pkgs/development/python-modules/python-crontab/default.nix
+++ b/pkgs/development/python-modules/python-crontab/default.nix
@@ -1,21 +1,24 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitLab,
   python-dateutil,
   pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-crontab";
   version = "3.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_crontab";
-    inherit version;
-    hash = "sha256-AHyK7mjd3z4E7E3OD6wSS5O9aL50cPyV0qlhehXeKRs=";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "doctormo";
+    repo = "python-crontab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eJXtvTRwokbewWrTArHJ2FXGDLvlkGA/5ZZR01koMW8=";
   };
 
   build-system = [ setuptools ];
@@ -24,15 +27,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    "test_07_non_posix_shell"
-    # doctest that assumes /tmp is writeable, awkward to patch
-    "test_03_usage"
-    # Test is assuming $CURRENT_YEAR is not a leap year
-    "test_19_frequency_at_month"
-    "test_20_frequency_at_year"
-  ];
-
   pythonImportsCheck = [ "crontab" ];
 
   meta = {
@@ -42,7 +36,10 @@ buildPythonPackage rec {
       and accessing the system cron automatically and simply using a direct API.
     '';
     homepage = "https://gitlab.com/doctormo/python-crontab/";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ kfollesdal ];
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [
+      fab
+      kfollesdal
+    ];
   };
-}
+})
