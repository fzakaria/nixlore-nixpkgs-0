From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.djangorestframework-guardian: 0.3.0 -> 0.4.0, switch to pyproject and run tests with pytest
Date: Mon, 18 Aug 2025 01:11:13 +0000
Message-ID: <434598.patch.e6330dcf1813@nixpkgs.nixlore.dev>
In-Reply-To: <434598@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598/commits/e6330dcf18132a52cd0dcf9ddd1fb4efd003b95f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-guardian/default.nix  | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework-guardian/default.nix b/pkgs/development/python-modules/djangorestframework-guardian/default.nix
index 4d4a1d45fc9c..d722ff95ee74 100644
--- a/pkgs/development/python-modules/djangorestframework-guardian/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-guardian/default.nix
@@ -2,36 +2,38 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  django,
   django-guardian,
   djangorestframework,
+  pytest-django,
+  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "djangorestframework-guardian";
-  version = "0.3.0";
-  format = "setuptools";
+  version = "0.4.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rpkilby";
     repo = "django-rest-framework-guardian";
     rev = version;
-    hash = "sha256-jl/VEl1pUHU8J1d5ZQSGJweNJayIGw1iVAmwID85fqw=";
+    hash = "sha256-7SaKyWoLen5DAwSyrWeA4rEmjXMcPwJ7LM7WYxk+IKs=";
   };
 
-  postPatch = ''
-    chmod +x manage.py
-    patchShebangs manage.py
-  '';
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     django-guardian
     djangorestframework
   ];
 
-  checkPhase = ''
-    ./manage.py test
-  '';
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   pythonImportsCheck = [ "rest_framework_guardian" ];
 
@@ -40,7 +42,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/rpkilby/django-rest-framework-guardian";
     license = licenses.bsd3;
     maintainers = [ ];
-    # unmaintained, last compatible version is 3.x, use djangorestframework-guardian2 instead
-    broken = lib.versionAtLeast django.version "4";
   };
 }
