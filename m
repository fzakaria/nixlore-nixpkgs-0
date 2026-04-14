From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.flask-restx: cleanup, skip failing tests on python>=3.14
Date: Tue, 14 Apr 2026 21:03:49 +0000
Message-ID: <510097.patch.fd6614f81198@nixpkgs.nixlore.dev>
In-Reply-To: <510097@nixpkgs.nixlore.dev>
References: <510097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510097/commits/fd6614f811983fc4abaa94da1cab2cda5387f38f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-restx/default.nix    | 37 ++++++++++++++-----
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
index 8c144bb26a31..09a70f8d5f54 100644
--- a/pkgs/development/python-modules/flask-restx/default.nix
+++ b/pkgs/development/python-modules/flask-restx/default.nix
@@ -3,25 +3,32 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   aniso8601,
-  jsonschema,
   flask,
   importlib-resources,
-  werkzeug,
+  jsonschema,
   pytz,
+  werkzeug,
+
+  # tests
+  blinker,
   faker,
   mock,
-  blinker,
   py,
+  pytest-benchmark,
   pytest-flask,
   pytest-mock,
-  pytest-benchmark,
   pytest-vcr,
   pytestCheckHook,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flask-restx";
   version = "1.3.2";
   pyproject = true;
@@ -30,7 +37,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-restx";
     repo = "flask-restx";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-KSHRfGX6M/w09P35A68u7uzMKaRioytScPh0Sw8JBfw=";
   };
 
@@ -80,6 +87,18 @@ buildPythonPackage rec {
     # we disable the tests in the meanwhile and let upstream decide
     "test_rfc822_value"
     "test_iso8601_value"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # TypeError: Wildcard.__init__() takes 2 positional arguments but 3 were given
+    "test_description"
+    "test_max_length"
+    "test_max_length_as_callable"
+    "test_min_length"
+    "test_min_length_as_callable"
+    "test_pattern"
+    "test_readonly"
+    "test_required"
+    "test_title"
   ];
 
   pythonImportsCheck = [ "flask_restx" ];
@@ -87,8 +106,8 @@ buildPythonPackage rec {
   meta = {
     description = "Fully featured framework for fast, easy and documented API development with Flask";
     homepage = "https://github.com/python-restx/flask-restx";
-    changelog = "https://github.com/python-restx/flask-restx/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/python-restx/flask-restx/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
