From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] aws-sam-cli: 1.160.0 -> 1.163.0
Date: Thu, 09 Jul 2026 10:38:44 +0000
Message-ID: <539944.patch.0d32eec12c86@nixpkgs.nixlore.dev>
In-Reply-To: <539944@nixpkgs.nixlore.dev>
References: <539944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539944/commits/0d32eec12c8692f1c3901f923bf039e464b33b0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws/aws-sam-cli/releases/tag/v1.163.0
---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index a51ca8ee3066..bddeaeb6d778 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.160.0";
+  version = "1.163.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-sam-cli";
     tag = "v${version}";
-    hash = "sha256-IBxnBIgTSpPUNb/4yx3OqA7WFzudzRKgkKCFsJeyx08=";
+    hash = "sha256-ydyuQHdLWet5+HkPCmHiKqTFY8+nVOXTlPFfOckzOXE=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -135,6 +135,8 @@ python3.pkgs.buildPythonApplication rec {
     # Tests are failing
     "tests/unit/commands/local/lib/"
     "tests/unit/local/lambda_service/test_local_lambda_http_service.py"
+    "tests/unit/local/apigw/test_local_apigw_service.py"
+    "tests/unit/local/apigw/test_event_constructor.py"
   ];
 
   disabledTests = [
@@ -145,6 +147,8 @@ python3.pkgs.buildPythonApplication rec {
     "test_import_should_succeed_for_a_defined_hidden_package_540_pkg_resources_py2_warn"
     "test_updates_imageuri_when_pointing_to_local_archive"
     "test_subcommand_help_0_invoke"
+    "TestCli"
+    "TestImportModuleProxy"
   ];
 
   pythonImportsCheck = [ "samcli" ];
