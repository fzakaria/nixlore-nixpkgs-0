From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.approvaltests: 14.6.0 -> 15.0.0
Date: Wed, 16 Jul 2025 01:23:44 +0000
Message-ID: <425644.patch.507cbc57a0c0@nixpkgs.nixlore.dev>
In-Reply-To: <425644@nixpkgs.nixlore.dev>
References: <425644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425644/commits/507cbc57a0c08dfc5ce274fe77654252130badf8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/approvals/ApprovalTests.Python/compare/refs/tags/v14.6.0...refs/tags/v15.0.0

Changelog: https://github.com/approvals/ApprovalTests.Python/releases/tag/v15.0.0
---
 .../python-modules/approvaltests/default.nix         | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
index e75403f2e801..f089156fa44a 100644
--- a/pkgs/development/python-modules/approvaltests/default.nix
+++ b/pkgs/development/python-modules/approvaltests/default.nix
@@ -7,7 +7,6 @@
   empty-files,
   fetchFromGitHub,
   mock,
-  mrjob,
   numpy,
   pyperclip,
   pytest,
@@ -20,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "approvaltests";
-  version = "14.6.0";
+  version = "15.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "approvals";
     repo = "ApprovalTests.Python";
     tag = "v${version}";
-    hash = "sha256-hoBT83p2PHZR5NtVChdWK5SMjLt8llj59K5ODaKtRhQ=";
+    hash = "sha256-lXc81hQzxHxpg96OSWkkWmdmLOf4nU56dIKYVgLo+s8=";
   };
 
   build-system = [ setuptools ];
@@ -38,7 +37,6 @@ buildPythonPackage rec {
     beautifulsoup4
     empty-files
     mock
-    mrjob
     pyperclip
     pytest
     testfixtures
@@ -52,11 +50,9 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    "test_preceding_whitespace"
+    "test_warnings"
+    # test runs another python interpreter, ignoring $PYTHONPATH
     "test_command_line_verify"
-    # Tests expect paths below ApprovalTests.Python directory
-    "test_received_filename"
-    "test_pytest_namer"
   ];
 
   pythonImportsCheck = [
