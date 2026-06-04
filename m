From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.django-formtools: 2.5.1 -> 2.6.1
Date: Thu, 04 Jun 2026 17:37:48 +0000
Message-ID: <528045.patch.575805ab846f@nixpkgs.nixlore.dev>
In-Reply-To: <528045@nixpkgs.nixlore.dev>
References: <528045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528045/commits/575805ab846fe68cf56c5966524416a71bb9b15e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jazzband/django-formtools/blob/2.6.1/docs/changelog.rst
(cherry picked from commit 752218e1270b824926162c26437357d502d6c63b)
---
 .../django-formtools/default.nix              | 50 ++++++++++++-------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
index 5ece57bbcf67..3b38956a7fd6 100644
--- a/pkgs/development/python-modules/django-formtools/default.nix
+++ b/pkgs/development/python-modules/django-formtools/default.nix
@@ -2,41 +2,53 @@
   lib,
   buildPythonPackage,
   django,
-  fetchPypi,
-  python,
+  fetchFromGitHub,
+  setuptools,
   setuptools-scm,
+  pytestCheckHook,
+  pytest-django,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-formtools";
-  version = "2.5.1";
+  version = "2.6.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-R8s0VSxu/KCIhj1pMoTQT8NuqvNQ6yHhodk14N9SPJM=";
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-formtools";
+    tag = finalAttrs.version;
+    hash = "sha256-cg6bl2KJL2aOES7vWqrR25Bd6t9vWGTZLWtbMUhkCkg=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
-  checkPhase = ''
-    runHook preCheck
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
 
-    ${python.interpreter} -m django test --settings=tests.settings
-
-    runHook postCheck
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
   '';
 
+  disabledTests = [
+    # mismatch between test collection of django and pytest-django
+    "TestStorage"
+  ];
+
   pythonImportsCheck = [ "formtools" ];
 
   meta = {
-    description = "Set of high-level abstractions for Django forms";
+    description = "High-level abstractions for Django forms";
     homepage = "https://github.com/jazzband/django-formtools";
-    changelog = "https://github.com/jazzband/django-formtools/blob/master/docs/changelog.rst";
+    changelog = "https://github.com/jazzband/django-formtools/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     license = lib.licenses.bsd3;
-    maintainers = [
-    ];
+    maintainers = [ ];
   };
-}
+})
