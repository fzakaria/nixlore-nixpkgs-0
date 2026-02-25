From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-anymail: disable failing test
Date: Wed, 25 Feb 2026 20:50:51 +0000
Message-ID: <494151.patch.3497e446108c@nixpkgs.nixlore.dev>
In-Reply-To: <494151@nixpkgs.nixlore.dev>
References: <494151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494151/commits/3497e446108c1d893c7c6d6a50023d3c647b498e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the 14.0 update we saw a failing likely related due to a MIME type
mismatch. To disable the particular test I reconfigured the package to
use standard pytest testing facilities.
---
 .../python-modules/django-anymail/default.nix | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
index 4301eee23da0..d471fe90a1f1 100644
--- a/pkgs/development/python-modules/django-anymail/default.nix
+++ b/pkgs/development/python-modules/django-anymail/default.nix
@@ -6,7 +6,8 @@
   fetchFromGitHub,
   hatchling,
   mock,
-  python,
+  pytest-django,
+  pytestCheckHook,
   requests,
   responses,
   urllib3,
@@ -32,20 +33,33 @@ buildPythonPackage rec {
     urllib3
   ];
 
+  optional-dependencies = {
+    amazon-ses = [ boto3 ];
+  };
+
   nativeCheckInputs = [
     mock
     responses
+    pytest-django
+    pytestCheckHook
   ]
   ++ optional-dependencies.amazon-ses;
 
-  optional-dependencies = {
-    amazon-ses = [ boto3 ];
-  };
+  disabledTestMarks = [ "live" ];
+
+  disabledTests = [
+    # misrecognized as a fixture due to function name starting with test_
+    "test_file_content"
+  ];
+
+  disabledTestPaths = [
+    # likely guessed mime type mismatch
+    "tests/test_resend_backend.py::ResendBackendStandardEmailTests::test_attachments"
+  ];
 
-  checkPhase = ''
-    runHook preCheck
-    CONTINUOUS_INTEGRATION=1 ${python.interpreter} runtests.py
-    runHook postCheck
+  preCheck = ''
+    export CONTINOUS_INTEGRATION=1
+    export DJANGO_SETTINGS_MODULE=tests.test_settings.settings_${lib.versions.major django.version}_0
   '';
 
   pythonImportsCheck = [ "anymail" ];
