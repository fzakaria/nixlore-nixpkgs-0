From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chalice: 1.28.0 -> 1.32.0
Date: Sat, 23 Aug 2025 01:49:13 +0000
Message-ID: <436043.patch.4411c74216fb@nixpkgs.nixlore.dev>
In-Reply-To: <436043@nixpkgs.nixlore.dev>
References: <436043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436043/commits/4411c74216fb9f770220aee41b68ae01cf23df81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/chalice/compare/1.28.0...1.32.0

Changelog: https://github.com/aws/chalice/blob/1.32.0/CHANGELOG.md
---
 .../python-modules/chalice/default.nix        | 32 +++++--------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index 8d340ebad5b6..07eaeea56bd6 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -8,11 +8,9 @@
   hypothesis,
   inquirer,
   jmespath,
-  mock,
   mypy-extensions,
   pip,
-  pytest7CheckHook,
-  pythonOlder,
+  pytestCheckHook,
   pyyaml,
   requests,
   setuptools,
@@ -25,44 +23,33 @@
 
 buildPythonPackage rec {
   pname = "chalice";
-  version = "1.28.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "1.32.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "chalice";
     tag = version;
-    hash = "sha256-m3pSD4fahBW6Yt/w07Co4fTZD7k6as5cPwoK5QSry6M=";
+    hash = "sha256-7qmE78aFfq9XCl2zcx1dAVKZZb96Bu47tSW1Qp2vFl4=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "inquirer>=2.7.0,<3.0.0" "inquirer" \
-      --replace "pip>=9,<23.1" "pip" \
-  '';
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    attrs
+  dependencies = [
     botocore
     click
     inquirer
     jmespath
-    mypy-extensions
     pip
     pyyaml
     setuptools
     six
-    typing-extensions
     wheel
-    watchdog
   ];
 
   nativeCheckInputs = [
     hypothesis
-    mock
-    pytest7CheckHook
+    pytestCheckHook
     requests
     websocket-client
   ];
@@ -88,9 +75,6 @@ buildPythonPackage rec {
     # Don't build
     "test_can_generate_pipeline_for_all"
     "test_build_wheel"
-    # https://github.com/aws/chalice/issues/1850
-    "test_resolve_endpoint"
-    "test_endpoint_from_arn"
     # Tests require dist
     "test_setup_tar_gz_hyphens_in_name"
     "test_both_tar_gz"
@@ -103,7 +87,7 @@ buildPythonPackage rec {
     description = "Python Serverless Microframework for AWS";
     mainProgram = "chalice";
     homepage = "https://github.com/aws/chalice";
-    changelog = "https://github.com/aws/chalice/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/aws/chalice/blob/${src.tag}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = [ ];
   };
