From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cmd2: 4.2.2 -> 4.2.4
Date: Sat, 14 Nov 2026 20:49:42 +0000
Message-ID: <588344.patch.0cd281408e49@nixpkgs.nixlore.dev>
In-Reply-To: <588344@nixpkgs.nixlore.dev>
References: <588344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588344/commits/0cd281408e49f314193771db9341b960f1d3be06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-cmd2/cmd2/compare/4.2.2...4.2.4

Changelog: https://github.com/python-cmd2/cmd2/blob/4.2.4/CHANGELOG.md
---
 .../python-modules/cmd2/default.nix           | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 7d04043862af..00a6b9c5e37a 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -1,37 +1,43 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   glibcLocales,
-  gnureadline,
   prompt-toolkit,
   pyperclip,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
+  rich,
   rich-argparse,
   setuptools-scm,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "cmd2";
-  version = "4.2.2";
+  version = "4.2.4";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-jxr/M49pO+TFrgockosX1yiUDgM4YBhhWyXNzUq9bfM=";
+  src = fetchFromGitHub {
+    owner = "python-cmd2";
+    repo = "cmd2";
+    tag = finalAttrs.version;
+    hash = "sha256-htU0/cFg157tOWBdLwNvnHwvoXizJUIBcp2jgzFqQrQ=";
   };
 
+  pythonRelaxDeps = [ "prompt-toolkit" ];
+
   build-system = [ setuptools-scm ];
 
   dependencies = [
     prompt-toolkit
     pyperclip
+    rich
     rich-argparse
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin gnureadline;
+  ];
+
+  __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
     glibcLocales
@@ -41,8 +47,14 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Don't require vim for tests, it causes lots of rebuilds
+    # Don't require an editor just to be able to discover it
     "test_find_editor_not_specified"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # does not work under darwin sandbox
+    "test_history_file_bad_compression"
+    "test_history_file_bad_json"
+    "test_path_completion_complete_user"
   ];
 
   pythonImportsCheck = [ "cmd2" ];
@@ -55,7 +67,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Enhancements for standard library's cmd module";
     homepage = "https://github.com/python-cmd2/cmd2";
-    changelog = "https://github.com/python-cmd2/cmd2/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/python-cmd2/cmd2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ teto ];
   };
