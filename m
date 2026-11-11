From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ephem: cleanup, adopt, and modernize
Date: Wed, 11 Nov 2026 02:36:12 +0000
Message-ID: <586528.patch.cce2eafc3101@nixpkgs.nixlore.dev>
In-Reply-To: <586528@nixpkgs.nixlore.dev>
References: <586528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586528/commits/cce2eafc3101aa42c3c0a4b7921707ddb50d02ad
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Grok 4.7)
---
 .../python-modules/ephem/default.nix          | 47 ++++++++++++-------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index b95f0381f40c..46b99181dc7c 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -1,35 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pytest,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ephem";
   version = "4.2.1";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-kgyzA2nHn94QiMIGDVVepfilD9yAqSZYMv1b8ZXPFH8=";
+  src = fetchFromGitHub {
+    owner = "brandon-rhodes";
+    repo = "pyephem";
+    tag = finalAttrs.version;
+    hash = "sha256-oUeVpUX9Tcv6fSQku29mgVx0Je2X6TgIzHO8iuM5i+o=";
   };
 
-  nativeCheckInputs = [
-    pytest
-  ];
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  # JPLTest uses assets not distributed in package
-  checkPhase = ''
-    pytest --pyargs ephem.tests -k "not JPLTest"
+  # The unpacked sources shadow the installed extension module.
+  preCheck = ''
+    rm -r ephem
   '';
 
+  pytestFlags = [
+    "--pyargs"
+    "ephem.tests"
+  ];
+
+  disabledTests = [
+    # unittest.load_tests() attaches the JPL ephemeris path. Pytest collects
+    # the bare JPLTest class, which has no path.
+    "JPLTest"
+  ];
+
   pythonImportsCheck = [ "ephem" ];
 
   meta = {
-    description = "Compute positions of the planets and stars";
+    description = "Scientific-grade astronomy routines for Python";
     homepage = "https://github.com/brandon-rhodes/pyephem";
+    changelog = "https://github.com/brandon-rhodes/pyephem/blob/${finalAttrs.src.tag}/ephem/doc/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
-}
+})
