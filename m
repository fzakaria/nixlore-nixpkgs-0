From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-revealtype-injector: init at 0.9.0
Date: Tue, 07 Apr 2026 11:27:19 +0000
Message-ID: <507572.patch.d991fa47d2dc@nixpkgs.nixlore.dev>
In-Reply-To: <507572@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572/commits/d991fa47d2dcbcd710f209ae2ec8fa6b4609a8d9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-revealtype-injector/default.nix    | 88 +++++++++++++++++++
 .../pytest-9-compat.patch                     | 48 ++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 140 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-revealtype-injector/default.nix
 create mode 100644 pkgs/development/python-modules/pytest-revealtype-injector/pytest-9-compat.patch

diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/default.nix b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
new file mode 100644
index 000000000000..5d0fe6619af2
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  basedpyright,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  hatchling,
+  mypy,
+  pyrefly,
+  pyright,
+  pytest,
+  pytestCheckHook,
+  schema,
+  ty,
+  typeguard,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-revealtype-injector";
+  version = "0.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "abelcheung";
+    repo = "pytest-revealtype-injector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HXYH2CE6AQVBTm/Lse3qGMeNeuHVg5rqztVhSZKrry4=";
+  };
+
+  build-system = [ hatchling ];
+
+  patches = [
+    ./pytest-9-compat.patch
+
+    # Support mypy 1.20 additional schema fields
+    # https://github.com/abelcheung/pytest-revealtype-injector/pull/33
+    (fetchpatch2 {
+      url = "https://github.com/attilaolah/pytest-revealtype-injector/commit/f063c687a24b34daa0dd94f5fc2cf3a835211d0e.patch?full_index=1";
+      hash = "sha256-2+dYzwbUmFmmNQXdOekK1LfKX5zF9XBcdoC/0d/CrUQ=";
+    })
+  ];
+
+  buildInputs = [ pytest ];
+
+  dependencies = [
+    schema
+    typeguard
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    basedpyright
+    mypy
+    pyrefly
+    pyright
+    pytestCheckHook
+    ty
+  ];
+
+  # Upstream's pytester tests load the plugin explicitly in nested pytest runs.
+  preCheck = ''
+    export PYTEST_DISABLE_PLUGIN_AUTOLOAD=1
+  '';
+
+  pytestFlags = [ "--runpytest=subprocess" ];
+
+  disabledTests = [
+    # pyrefly does not infer reveal_type results for these AST transformations.
+    "test_nested_call"
+    "test_return_result"
+    # ty reports invalid-assignment before the runtime import tests execute.
+    "test_basic"
+    "test_import_as"
+    "test_import_module_as"
+  ];
+
+  pythonImportsCheck = [ "pytest_revealtype_injector" ];
+
+  meta = {
+    description = "Pytest plugin for replacing reveal_type calls with static and runtime checks";
+    homepage = "https://github.com/abelcheung/pytest-revealtype-injector";
+    changelog = "https://github.com/abelcheung/pytest-revealtype-injector/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+  };
+})
diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/pytest-9-compat.patch b/pkgs/development/python-modules/pytest-revealtype-injector/pytest-9-compat.patch
new file mode 100644
index 000000000000..0b34875fb574
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-revealtype-injector/pytest-9-compat.patch
@@ -0,0 +1,48 @@
+From 9f01ed9458bd5a47b7a7541758db6ba1385732a2 Mon Sep 17 00:00:00 2001
+From: Nixpkgs <nixpkgs@localhost>
+Date: Wed, 7 Oct 2026 01:08:32 +0200
+Subject: [PATCH] Fix compatibility with pytest 9 and Python 3.14
+
+---
+ src/pytest_revealtype_injector/main.py   | 2 +-
+ src/pytest_revealtype_injector/models.py | 4 ++--
+ 2 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/src/pytest_revealtype_injector/main.py b/src/pytest_revealtype_injector/main.py
+index 8aaf895..c59af8a 100644
+--- a/src/pytest_revealtype_injector/main.py
++++ b/src/pytest_revealtype_injector/main.py
+@@ -128,7 +128,7 @@ def revealtype_injector(
+             ) from e
+ 
+         if tc_result.var:  # Only pyright has this extra protection
+-            if tc_result.var != var_name:
++            if ast.dump(ast.parse(tc_result.var)) != ast.dump(ast.parse(var_name)):
+                 raise TypeCheckerError(
+                     f'Variable name should be "{tc_result.var}", but got "{var_name}"',
+                     pos.file,
+diff --git a/src/pytest_revealtype_injector/models.py b/src/pytest_revealtype_injector/models.py
+index 8c297de..a4e0ee2 100644
+--- a/src/pytest_revealtype_injector/models.py
++++ b/src/pytest_revealtype_injector/models.py
+@@ -16,7 +16,7 @@ from typing import (
+ )
+ 
+ import pytest
+-from _pytest.config import Notset  # pyright: ignore[reportPrivateImportUsage]
++from _pytest.compat import NOTSET  # pyright: ignore[reportPrivateImportUsage]
+ from schema import Schema
+ 
+ from .log import get_logger
+@@ -168,7 +168,7 @@ class TypeCheckerAdapter:
+         path_str = config.getoption(self.longopt_for_config())
+         # pytest addoption() should have set default value
+         # to None even when option is not specified
+-        assert not isinstance(path_str, Notset)
++        assert path_str is not NOTSET
+ 
+         if path_str is None:
+             self._logger.info(f"({self.id}) Using default configuration")
+-- 
+2.55.0
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dae7b65ac352..fe721e72da92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16704,6 +16704,10 @@ self: super: with self; {
 
   pytest-retry = callPackage ../development/python-modules/pytest-retry { };
 
+  pytest-revealtype-injector = callPackage ../development/python-modules/pytest-revealtype-injector {
+    inherit (pkgs) basedpyright pyrefly;
+  };
+
   pytest-reverse = callPackage ../development/python-modules/pytest-reverse { };
 
   pytest-ruff = callPackage ../development/python-modules/pytest-ruff { };
