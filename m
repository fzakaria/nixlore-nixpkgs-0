From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-notebook: fix build with pytest 9
Date: Wed, 27 May 2026 09:11:47 +0000
Message-ID: <524745.patch.f66ebcfba1b1@nixpkgs.nixlore.dev>
In-Reply-To: <524745@nixpkgs.nixlore.dev>
References: <524745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524745/commits/f66ebcfba1b1aab716119373eef8119572e9dc07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81a7ca2c6dfdb6bb16b37af4fe3902af3657a7ed)
---
 .../pytest-notebook/default.nix               |  5 +++
 .../pytest9-collect-hook.patch                | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-notebook/pytest9-collect-hook.patch

diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 6d24c8c2ac60..5273c7540626 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -38,6 +38,11 @@ buildPythonPackage rec {
     hash = "sha256-LoK0wb7rAbVbgyURCbSfckWvJDef3tPY+7V4YU1IBRU=";
   };
 
+  patches = [
+    # Rename pytest_collect_file hook parameter `path` -> `file_path` for pytest 9.
+    ./pytest9-collect-hook.patch
+  ];
+
   postPatch = ''
     # we disable the tests relying on coverage for unrelated reasons
     substituteInPlace tests/test_execution.py \
diff --git a/pkgs/development/python-modules/pytest-notebook/pytest9-collect-hook.patch b/pkgs/development/python-modules/pytest-notebook/pytest9-collect-hook.patch
new file mode 100644
index 000000000000..c35a77dd6159
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-notebook/pytest9-collect-hook.patch
@@ -0,0 +1,31 @@
+--- a/pytest_notebook/plugin.py
++++ b/pytest_notebook/plugin.py
+@@ -11,6 +11,7 @@
+
+ """
+ import os
++from fnmatch import fnmatch
+ import shlex
+
+ import pytest
+@@ -263,16 +264,16 @@
+     return NBRegressionFixture(**kwargs)
+
+
+-def pytest_collect_file(path, parent):
++def pytest_collect_file(file_path, parent):
+     """Collect Jupyter notebooks using the specified pytest hook."""
+     kwargs, other_args = gather_config_options(parent.config)
+     if other_args.get("nb_test_files", False) and any(
+-        path.fnmatch(pat) for pat in other_args.get("nb_file_fnmatch", ["*.ipynb"])
++        fnmatch(file_path.name, pat) for pat in other_args.get("nb_file_fnmatch", ["*.ipynb"])
+     ):
+         try:
+-            return JupyterNbCollector.from_parent(parent, fspath=path)
++            return JupyterNbCollector.from_parent(parent, path=file_path)
+         except AttributeError:
+-            return JupyterNbCollector(path, parent)
++            return JupyterNbCollector(file_path, parent)
+
+
+ class JupyterNbCollector(pytest.File):
