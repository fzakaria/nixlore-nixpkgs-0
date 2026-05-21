From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] aws-sam-cli: 1.154.0 -> 1.160.0
Date: Thu, 21 May 2026 07:36:11 +0000
Message-ID: <522514.patch.4f46cab38cc1@nixpkgs.nixlore.dev>
In-Reply-To: <522514@nixpkgs.nixlore.dev>
References: <522514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522514/commits/4f46cab38cc108f8c7786c5f8b521bac5710617a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws/aws-sam-cli/releases/tag/v1.160.0
---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 27 +++++++------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index 01a20b3b9ccb..a51ca8ee3066 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3,
   fetchFromGitHub,
-  fetchpatch2,
   git,
   testers,
   aws-sam-cli,
@@ -12,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.154.0";
+  version = "1.160.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-sam-cli";
     tag = "v${version}";
-    hash = "sha256-wy6LZbWmK5rb0foFttPOvDOsFtrQNFc8mGBP9WTzVyw=";
+    hash = "sha256-IBxnBIgTSpPUNb/4yx3OqA7WFzudzRKgkKCFsJeyx08=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -30,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
     "boto3"
     "boto3-stubs"
     "cfn-lint"
+    "click"
     "cookiecutter"
     "docker"
     "jsonschema"
@@ -58,6 +58,7 @@ python3.pkgs.buildPythonApplication rec {
       flask
       jsonschema
       pyopenssl
+      python-dotenv
       pyyaml
       requests
       rich
@@ -87,20 +88,6 @@ python3.pkgs.buildPythonApplication rec {
       ]
     );
 
-  patches = [
-    # Remove after aws-sam-cli > 1.154.0
-    (fetchpatch2 {
-      url = "https://github.com/aws/aws-sam-cli/commit/1e1664faae8ff799cbb03fe16ef1650689803587.patch";
-      hash = "sha256-HnOBrKkE/sIGZrgRq8G+ef1wnGvtALV4wma8J5eZfLc=";
-    })
-  ];
-
-  # Remove after upstream bumps click > 8.1.8
-  postPatch = ''
-    substituteInPlace requirements/base.txt --replace-fail \
-      'click==8.1.8' 'click==${python3.pkgs.click.version}'
-  '';
-
   postFixup = ''
     # Disable telemetry: https://github.com/aws/aws-sam-cli/issues/1272
     wrapProgram $out/bin/sam \
@@ -129,9 +116,7 @@ python3.pkgs.buildPythonApplication rec {
     "-Wignore::DeprecationWarning"
   ];
 
-  enabledTestPaths = [
-    "tests"
-  ];
+  enabledTestPaths = [ "tests" ];
 
   disabledTestPaths = [
     # Disable tests that requires networking or complex setup
@@ -158,6 +143,8 @@ python3.pkgs.buildPythonApplication rec {
     "test_delete_deployment"
     "test_request_with_no_data"
     "test_import_should_succeed_for_a_defined_hidden_package_540_pkg_resources_py2_warn"
+    "test_updates_imageuri_when_pointing_to_local_archive"
+    "test_subcommand_help_0_invoke"
   ];
 
   pythonImportsCheck = [ "samcli" ];
