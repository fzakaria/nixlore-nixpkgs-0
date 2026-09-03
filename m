From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.osc-lib: 4.6.0 -> 4.7.0
Date: Thu, 03 Sep 2026 03:22:08 +0000
Message-ID: <559362.patch.5693ecc3e6cd@nixpkgs.nixlore.dev>
In-Reply-To: <559362@nixpkgs.nixlore.dev>
References: <559362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559362/commits/5693ecc3e6cdb6f51315cf83826f6cc23e3c7df7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/osc-lib/compare/4.6.0...4.7.0
---
 .../python-modules/osc-lib/default.nix        | 32 ++++++-------------
 .../python-modules/osc-lib/fix-pyproject.diff | 18 -----------
 2 files changed, 10 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/osc-lib/fix-pyproject.diff

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index bc8801c50dbe..cf0957ef0cfb 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -12,26 +12,22 @@
   requests-mock,
   setuptools,
   stdenv,
-  stestr,
+  stestrCheckHook,
   stevedore,
 }:
 
 buildPythonPackage rec {
   pname = "osc-lib";
-  version = "4.6.0";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "osc-lib";
     tag = version;
-    hash = "sha256-XwOJSd3k/74FvSZGveSTjH+KGLlQ2jNbk8GrTzFhbL0=";
+    hash = "sha256-GVjzDPmASEItGsZCjH+tjgP8bRf5WgEOoDr+uOhQtws=";
   };
 
-  patches = [
-    ./fix-pyproject.diff
-  ];
-
   env.PBR_VERSION = version;
 
   build-system = [
@@ -51,23 +47,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     requests-mock
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase =
-    let
-      disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-        "osc_lib.tests.test_shell.TestShellCli.test_shell_args_cloud_public"
-        "osc_lib.tests.test_shell.TestShellCli.test_shell_args_precedence"
-        "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_1"
-        "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_2"
-      ];
-    in
-    ''
-      runHook preCheck
-      stestr run -e <(echo "${lib.concatStringsSep "\n" disabledTests}")
-      runHook postCheck
-    '';
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "osc_lib.tests.test_shell.TestShellCli.test_shell_args_cloud_public"
+    "osc_lib.tests.test_shell.TestShellCli.test_shell_args_precedence"
+    "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_1"
+    "osc_lib.tests.test_shell.TestShellCliPrecedence.test_shell_args_precedence_2"
+  ];
 
   pythonImportsCheck = [
     "osc_lib"
diff --git a/pkgs/development/python-modules/osc-lib/fix-pyproject.diff b/pkgs/development/python-modules/osc-lib/fix-pyproject.diff
deleted file mode 100644
index 3fd734b7c303..000000000000
--- a/pkgs/development/python-modules/osc-lib/fix-pyproject.diff
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 34680b2..95f573c 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -37,10 +37,9 @@ test = [
-     "testtools>=2.2.0",  # MIT
- ]
- 
--[tool.setuptools]
--packages = [
--    "osc_lib"
--]
-+[tool.setuptools.packages.find]
-+where = ["."]
-+include = ["osc_lib*"]
- 
- [tool.mypy]
- show_column_numbers = true
