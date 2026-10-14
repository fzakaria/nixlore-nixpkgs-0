From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.django-ipware: 7.0.1 -> 8.0.0
Date: Wed, 14 Oct 2026 20:54:47 +0000
Message-ID: <574142.patch.1effea13e150@nixpkgs.nixlore.dev>
In-Reply-To: <574142@nixpkgs.nixlore.dev>
References: <574142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574142/commits/1effea13e150feeaa97dc9cd14f0615f13f4c1d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/un33k/django-ipware/compare/v7.0.1...v8.0.0

Changelog: https://github.com/un33k/django-ipware/blob/v8.0.0/CHANGELOG.md
---
 .../python-modules/django-ipware/default.nix         | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-ipware/default.nix b/pkgs/development/python-modules/django-ipware/default.nix
index 95cf8140e306..869dddf680be 100644
--- a/pkgs/development/python-modules/django-ipware/default.nix
+++ b/pkgs/development/python-modules/django-ipware/default.nix
@@ -3,40 +3,38 @@
   buildPythonPackage,
   fetchFromGitHub,
   django,
+  hatchling,
   python-ipware,
-  setuptools,
   pytestCheckHook,
   pytest-django,
 }:
 
 buildPythonPackage rec {
   pname = "django-ipware";
-  version = "7.0.1";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "django-ipware";
     tag = "v${version}";
-    hash = "sha256-jLEHhJ6oNT1tsSqMbfPw1tb2Z/iQa8V6LpbT4ChLKI4=";
+    hash = "sha256-T+9AUpxe7VrB6UzS9sWYaMtti6cz35S0nKJbYWLSF2c=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     django
     python-ipware
   ];
 
-  env.DJANGO_SETTINGS_MODULE = "ipware.tests.testsettings";
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-django
   ];
 
-  enabledTestPaths = [ "ipware/tests/tests*.py" ];
-
   # pythonImportsCheck fails with:
   # django.core.exceptions.ImproperlyConfigured: Requested setting IPWARE_META_PRECEDENCE_ORDER, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
 
