From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dateutil: 2.9.0.post0 -> 4.0.0
Date: Thu, 22 Oct 2026 02:48:17 +0000
Message-ID: <577163.patch.e50892b419f2@nixpkgs.nixlore.dev>
In-Reply-To: <577163@nixpkgs.nixlore.dev>
References: <577163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577163/commits/e50892b419f29f80d62808acf41bc09023776ac2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dateutil/dateutil/compare/2.9.0.post0...4.0.0

Changelog: https://github.com/dateutil/dateutil/blob/4.0.0/NEWS
---
 .../python-dateutil/default.nix               | 64 ++++++++++++++-----
 1 file changed, 47 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/python-dateutil/default.nix b/pkgs/development/python-modules/python-dateutil/default.nix
index 21a4668f1f43..4a04578f4921 100644
--- a/pkgs/development/python-modules/python-dateutil/default.nix
+++ b/pkgs/development/python-modules/python-dateutil/default.nix
@@ -1,33 +1,63 @@
 {
   lib,
+  attrs,
   buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  six,
+  fetchFromGitHub,
+  freezegun,
+  hatch-fancy-pypi-readme,
+  hatch-vcs,
+  hatchling,
+  hypothesis,
+  pytest-cov,
+  pytestCheckHook,
+  tzdata,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-dateutil";
-  version = "2.9.0.post0";
+  version = "4.0.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-N91UII2n4c2HU4ghfV4A69QXkkn5D7ckN+kaNUWaCtM=";
+  src = fetchFromGitHub {
+    owner = "dateutil";
+    repo = "dateutil";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-rd49RRes+SeY1CLgGzLaj0uCfAMQ3FyWIQef6s1hzRs=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools_scm<8.0" "setuptools_scm"
-  '';
-
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    hatch-fancy-pypi-readme
+    hatch-vcs
+    hatchling
+  ];
 
-  propagatedBuildInputs = [ six ];
+  dependencies = [
+    tzdata
+  ];
 
   # cyclic dependency: tests need freezegun, which depends on python-dateutil
   doCheck = false;
 
+  nativeCheckInputs = [
+    attrs
+    freezegun
+    hypothesis
+    pytest-cov
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # the sandbox breaks timezone assumptions
+    "test_gettz_local_abbreviation_without_time_zone_data"
+    "test_tzlocal_local_time_trim_colon"
+  ];
+
+  passthru.tests = {
+    pytest = finalAttrs.finalPackage.overrideAttrs {
+      doInstallCheck = true;
+    };
+  };
+
   pythonImportsCheck = [
     "dateutil.easter"
     "dateutil.parser"
@@ -39,7 +69,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/dateutil/dateutil/blob/${version}/NEWS";
+    changelog = "https://github.com/dateutil/dateutil/blob/${finalAttrs.src.tag}/NEWS";
     description = "Powerful extensions to the standard datetime module";
     homepage = "https://github.com/dateutil/dateutil/";
     license = with lib.licenses; [
@@ -48,4 +78,4 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
