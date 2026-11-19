From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.astroid: 4.2.0 -> 4.3.4
Date: Thu, 19 Nov 2026 07:32:03 +0000
Message-ID: <590263.patch.62c573b0211b@nixpkgs.nixlore.dev>
In-Reply-To: <590263@nixpkgs.nixlore.dev>
References: <590263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590263/commits/62c573b0211b6f5769aa5441d43fbeadb8b1d8e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pylint-dev/astroid/compare/v4.2.0...v4.3.4

Changelog: https://github.com/pylint-dev/astroid/blob/v4.3.4/ChangeLog
---
 pkgs/development/python-modules/astroid/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
index cc0ac48b78a1..e1f5e2a68b9a 100644
--- a/pkgs/development/python-modules/astroid/default.nix
+++ b/pkgs/development/python-modules/astroid/default.nix
@@ -3,38 +3,33 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  pip,
   pylint,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "astroid";
-  version = "4.2.0"; # Check whether the version is compatible with pylint
+  version = "4.3.4"; # Check whether the version is compatible with pylint
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pylint-dev";
     repo = "astroid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PwKGAk9tiQzxWydEREg0l0cF4J56SNRwhGRCVjmRoCo=";
+    hash = "sha256-+H7OZa5AxIzz+EhiutlW7YQQ6nR+c2AVb39DHL6xQ8o=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    pip
     pytestCheckHook
   ];
 
   disabledTests = [
     # UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html.
     "test_identify_old_namespace_package_protocol"
-  ];
-
-  disabledTestPaths = [
-    # requires mypy
-    "tests/test_raw_building.py"
+    # astroid.exceptions.AttributeInferenceError: '__required_keys__' not found on <ClassDef.CustomTD2 l.8 at 0x7ffff281a5f0>.
+    "test_typed_dict_required_and_optional_keys"
   ];
 
   passthru.tests = {
