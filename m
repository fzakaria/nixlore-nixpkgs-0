From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dash: 3.0.4 -> 3.2.0
Date: Sat, 13 Sep 2025 19:30:42 +0000
Message-ID: <442717.patch.3e6093d4b29a@nixpkgs.nixlore.dev>
In-Reply-To: <442717@nixpkgs.nixlore.dev>
References: <442717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442717/commits/3e6093d4b29a943de8152655cec2b3795c7c03de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/plotly/dash/blob/v3.2.0/CHANGELOG.md
---
 .../python-modules/dash/default.nix           | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index 3f185c962a25..165aac8722b7 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -28,22 +28,24 @@
   psutil,
   flask-compress,
 
+  flaky,
   pytestCheckHook,
   pytest-mock,
   mock,
+  numpy,
   pyyaml,
 }:
 
 buildPythonPackage rec {
   pname = "dash";
-  version = "3.0.4";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "dash";
     tag = "v${version}";
-    hash = "sha256-KCGVdD1L+U2KbktU2GU19BQ6wRcmEeYtC/v8UrFTyto=";
+    hash = "sha256-7wSUPAcPvY5Q5Ws2mLjiY599oZlo5SA6Pa8QnS7pgvg=";
   };
 
   nativeBuildInputs = [
@@ -107,20 +109,33 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    flaky
     pytestCheckHook
     pytest-mock
     mock
+    numpy
     pyyaml
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTestPaths = [
     "tests/unit/test_browser.py"
     "tests/unit/test_app_runners.py" # Uses selenium
     "tests/integration"
+    # dash_test_components is not available
+    "tests/async_tests/test_async_callbacks.py"
+    "tests/async_tests/test_async_background_callbacks.py"
+    "tests/background_callback/"
+    "tests/compliance/test_typing.py"
   ];
 
   pythonImportsCheck = [ "dash" ];
 
+  disabledTests = [
+    # Import error
+    "test_missing_flask_compress_raises"
+  ];
+
   meta = {
     changelog = "https://github.com/plotly/dash/blob/${src.tag}/CHANGELOG.md";
     description = "Python framework for building analytical web applications";
