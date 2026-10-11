From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.devtools: 0.12.2 -> 0.13.0
Date: Sun, 11 Oct 2026 22:44:13 +0000
Message-ID: <572997.patch.4bee2bbd0b4e@nixpkgs.nixlore.dev>
In-Reply-To: <572997@nixpkgs.nixlore.dev>
References: <572997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572997/commits/4bee2bbd0b4eeb25d13748973e040ef85edaf472
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samuelcolvin/python-devtools/compare/v0.12.2...v0.13.0
Changelog: https://github.com/samuelcolvin/python-devtools/releases/tag/v0.13.0
---
 .../python-modules/devtools/default.nix       | 18 ++------
 .../devtools/fix-test-ast-expr.patch          | 44 -------------------
 2 files changed, 4 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/devtools/fix-test-ast-expr.patch

diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
index 07218162bb4e..71e58da5299c 100644
--- a/pkgs/development/python-modules/devtools/default.nix
+++ b/pkgs/development/python-modules/devtools/default.nix
@@ -3,36 +3,31 @@
   asttokens,
   buildPythonPackage,
   executing,
-  hatchling,
   fetchFromGitHub,
   pygments,
   pytest-mock,
   pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "devtools";
-  version = "0.12.2";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "samuelcolvin";
     repo = "python-${pname}";
     tag = "v${version}";
-    hash = "sha256-1HFbNswdKa/9cQX0Gf6lLW1V5Kt/N4X6/5kQDdzp1Wo=";
+    hash = "sha256-uy8DIP0szpo1gCm88GR32QOHZqtIQSpuxK63UNMFsn8=";
   };
 
-  patches = [
-    # https://github.com/samuelcolvin/python-devtools/pull/166
-    ./fix-test-ast-expr.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'asttokens>=2.0.0,<3.0.0' 'asttokens>=2.0.0'
   '';
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   dependencies = [
     asttokens
@@ -55,11 +50,6 @@ buildPythonPackage rec {
     "test_expr_render"
   ];
 
-  disabledTestPaths = [
-    # pytester_pretty is not available in Nixpkgs
-    "tests/test_insert_assert.py"
-  ];
-
   pythonImportsCheck = [ "devtools" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/devtools/fix-test-ast-expr.patch b/pkgs/development/python-modules/devtools/fix-test-ast-expr.patch
deleted file mode 100644
index d9f003c6bf26..000000000000
--- a/pkgs/development/python-modules/devtools/fix-test-ast-expr.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 7a95b33f8fe9b2d426c2680291ccbae2e973faa0 Mon Sep 17 00:00:00 2001
-From: Tom Hunze <dev@thunze.de>
-Date: Sun, 4 May 2025 00:49:57 +0200
-Subject: [PATCH] Fix `test_ast_expr` for Python 3.13
-
----
- tests/test_prettier.py | 17 +++++++++++++++++
- 1 file changed, 17 insertions(+)
-
-diff --git a/tests/test_prettier.py b/tests/test_prettier.py
-index 298dc58..0f24756 100644
---- a/tests/test_prettier.py
-+++ b/tests/test_prettier.py
-@@ -486,6 +486,7 @@ class User(SQLAlchemyBase):
- 
- 
- @pytest.mark.skipif(sys.version_info < (3, 9), reason='no indent on older versions')
-+@pytest.mark.skipif(sys.version_info >= (3, 13), reason='show_empty=False on newer versions')
- def test_ast_expr():
-     assert pformat(ast.parse('print(1, 2, round(3))', mode='eval')) == (
-         "Expression("
-@@ -503,6 +504,22 @@ def test_ast_expr():
-     )
- 
- 
-+@pytest.mark.skipif(sys.version_info < (3, 13), reason='no show_empty on older versions')
-+def test_ast_expr_show_empty():
-+    assert pformat(ast.parse('print(1, 2, round(3))', mode='eval')) == (
-+        "Expression("
-+        "\n    body=Call("
-+        "\n        func=Name(id='print', ctx=Load()),"
-+        "\n        args=["
-+        "\n            Constant(value=1),"
-+        "\n            Constant(value=2),"
-+        "\n            Call("
-+        "\n                func=Name(id='round', ctx=Load()),"
-+        "\n                args=["
-+        "\n                    Constant(value=3)])]))"
-+    )
-+
-+
- @pytest.mark.skipif(sys.version_info < (3, 9), reason='no indent on older versions')
- def test_ast_module():
-     assert pformat(ast.parse('print(1, 2, round(3))')).startswith('Module(\n    body=[')
