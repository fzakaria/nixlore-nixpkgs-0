From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-crossdomainmedia: format to pyproject
Date: Mon, 10 Aug 2026 17:18:36 +0000
Message-ID: <551198.patch.539142f61ae1@nixpkgs.nixlore.dev>
In-Reply-To: <551198@nixpkgs.nixlore.dev>
References: <551198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551198/commits/539142f61ae100bdc26727de2aaa897cbe3cd51e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run tests with pytest as well
---
 .../django-crossdomainmedia/default.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-crossdomainmedia/default.nix b/pkgs/development/python-modules/django-crossdomainmedia/default.nix
index 652a02851238..e4cc94c21230 100644
--- a/pkgs/development/python-modules/django-crossdomainmedia/default.nix
+++ b/pkgs/development/python-modules/django-crossdomainmedia/default.nix
@@ -2,16 +2,16 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   django,
   pytestCheckHook,
   pytest-django,
-  python,
 }:
 
 buildPythonPackage {
   pname = "django-crossdomainmedia";
   version = "0.0.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stefanw";
@@ -23,14 +23,18 @@ buildPythonPackage {
     hash = "sha256-nwFUm+cxokZ38c5D77z15gIO/kg49oRACOl6+eGGEtQ=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [ django ];
 
-  checkPhase = ''
-    ${python.interpreter} manage.py test
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
-  # django.core.exceptions.ImproperlyConfigured: Requested setting DEBUG, but settings are not configured.
-  # pythonImportsCheck = [ "crossdomainmedia" ];
+  enabledTestPaths = [ "tests/tests.py" ];
 
   meta = {
     description = "Django application to retrieve user's IP address";
