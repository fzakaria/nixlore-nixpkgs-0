From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-celery-email: format to pyproject
Date: Mon, 10 Aug 2026 02:22:04 +0000
Message-ID: <550984.patch.af67d90f57ef@nixpkgs.nixlore.dev>
In-Reply-To: <550984@nixpkgs.nixlore.dev>
References: <550984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550984/commits/af67d90f57efbfdabe6c9b9a0f24be2a2361c02c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also some slight cleanups and explain why it doesn't use pytestCheckHook
---
 .../python-modules/django-celery-email/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-celery-email/default.nix b/pkgs/development/python-modules/django-celery-email/default.nix
index 368dce09ba1e..3965a8c2fa85 100644
--- a/pkgs/development/python-modules/django-celery-email/default.nix
+++ b/pkgs/development/python-modules/django-celery-email/default.nix
@@ -2,18 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   django,
   django-appconf,
   celery,
   pytest-django,
-  pytestCheckHook,
+  pytest,
   python,
 }:
 
 buildPythonPackage rec {
   pname = "django-celery-email";
   version = "3.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pmclanahan";
@@ -22,7 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-LBavz5Nh2ObmIwLCem8nHvsuKgPwkzbS/OzFPmSje/M=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     django
     django-appconf
     celery
@@ -32,9 +35,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-django
-    pytestCheckHook
+    pytest
   ];
 
+  pytestFlags = [ "tests/tests.py" ];
+
+  # Don't use pytestCheckHook since tests need to override the django `EMAIL_BACKEND` which can only be done in python
   checkPhase = ''
     ${python.executable} runtests.py
   '';
