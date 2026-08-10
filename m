From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-configurations: format to pyproject, enable tests
Date: Mon, 10 Aug 2026 03:11:00 +0000
Message-ID: <550992.patch.fc83422a5860@nixpkgs.nixlore.dev>
In-Reply-To: <550992@nixpkgs.nixlore.dev>
References: <550992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550992/commits/fc83422a586070e0631714906e04c11a3a9959c3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the license for this one was wrong again somehow. Why does this
keep getting mixed up? I'll never know.

Part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../django-configurations/default.nix         | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/django-configurations/default.nix b/pkgs/development/python-modules/django-configurations/default.nix
index 85713ee2cbd6..05afc54c5ec3 100644
--- a/pkgs/development/python-modules/django-configurations/default.nix
+++ b/pkgs/development/python-modules/django-configurations/default.nix
@@ -7,49 +7,56 @@
   django,
   django-cache-url,
   fetchPypi,
-  mock,
+  fetchpatch,
   setuptools-scm,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "django-configurations";
   version = "2.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-blCDdX4rvfm7eFBWdTa5apNRX2sXUD10ko/2KNsuDpQ=";
   };
 
-  buildInputs = [ setuptools-scm ];
+  patches = [
+    # The `DISABLE_SERVER_SIDE_CURSORS` setting is new to django 6 and without this patch test a dict-equality test fails
+    (fetchpatch {
+      name = "fix-tests.patch";
+      url = "https://github.com/jazzband/django-configurations/commit/63cac8d54eed7267e208556838499e41cb30f658.patch?full_index=1";
+      hash = "sha256-xXDl2fSF+PglDERtp4/SJ8QIoy8zLD8ly4JZoLH8Vco=";
+    })
+  ];
+
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   nativeCheckInputs = [
-    mock
     dj-database-url
     dj-email-url
     dj-search-url
     django-cache-url
+    unittestCheckHook
   ];
 
   checkPhase = ''
     export PYTHONPATH=.:$PYTHONPATH
     export DJANGO_SETTINGS_MODULE="tests.settings.main"
     export DJANGO_CONFIGURATION="Test"
-    ${django}/bin/django-admin.py test
+    $out/bin/django-cadmin test -v2
   '';
 
-  # django.core.exceptions.ImproperlyConfigured: django-configurations settings importer wasn't correctly installed
-  doCheck = false;
-
   pythonImportsCheck = [ "configurations" ];
 
   meta = {
     description = "Helper for organizing Django settings";
     mainProgram = "django-cadmin";
     homepage = "https://django-configurations.readthedocs.io/";
-    license = lib.licenses.bsd0;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
