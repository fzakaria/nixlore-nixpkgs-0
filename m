From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-classy-tags: format to pyproject
Date: Mon, 10 Aug 2026 02:50:25 +0000
Message-ID: <550989.patch.0a2f5eda179a@nixpkgs.nixlore.dev>
In-Reply-To: <550989@nixpkgs.nixlore.dev>
References: <550989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550989/commits/0a2f5eda179ac6fed9868cd1ea4335ba749264ae
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enable tests and fix the metadata
---
 .../django-classy-tags/default.nix            | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-classy-tags/default.nix b/pkgs/development/python-modules/django-classy-tags/default.nix
index 394555df430f..9b7b54c9ad76 100644
--- a/pkgs/development/python-modules/django-classy-tags/default.nix
+++ b/pkgs/development/python-modules/django-classy-tags/default.nix
@@ -1,30 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   django,
+  pytestCheckHook,
+  pytest-django,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "django-classy-tags";
   version = "4.1.0";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-yNnRqi+m5xxNhm303RHSOmm40lu7dQskkKF7Fhd07lk=";
+  src = fetchFromGitHub {
+    owner = "django-cms";
+    repo = "django-classy-tags";
+    tag = finalAttrs.version;
+    hash = "sha256-JC8z3Y39hYUXCrnN+Bi3w5DYhPGegloLo9LZfe0MtIM=";
   };
 
-  propagatedBuildInputs = [ django ];
+  build-system = [ setuptools ];
 
-  # pypi version doesn't include runtest.py, needed to run tests
-  doCheck = false;
+  dependencies = [ django ];
+
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
 
   pythonImportsCheck = [ "classytags" ];
 
   meta = {
     description = "Class based template tags for Django";
-    homepage = "https://github.com/divio/django-classy-tags";
+    downloadPage = "https://github.com/django-cms/django-classy-tags";
+    homepage = "https://django-classy-tags.readthedocs.io";
     changelog = "https://github.com/django-cms/django-classy-tags/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
