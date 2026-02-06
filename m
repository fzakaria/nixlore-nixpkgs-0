From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.wrapt: fix pytest 9 compat
Date: Fri, 06 Feb 2026 16:13:03 +0000
Message-ID: <487673.patch.8b770a58ed3e@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/8b770a58ed3eb7188a2c82336d669bbd0bbc2516
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of upgrading, because the opentelemetry packages don't support
wrapt 2.0.
---
 .../python-modules/wrapt/default.nix          |  2 +
 .../python-modules/wrapt/pytest9-compat.patch | 59 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/wrapt/pytest9-compat.patch

diff --git a/pkgs/development/python-modules/wrapt/default.nix b/pkgs/development/python-modules/wrapt/default.nix
index 49161d50a549..4f947d1c42d6 100644
--- a/pkgs/development/python-modules/wrapt/default.nix
+++ b/pkgs/development/python-modules/wrapt/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-QduT5bncXi4LeI034h5Pqtwybru0QcQIYI7cMchLy7c=";
   };
 
+  patches = [ ./pytest9-compat.patch ];
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/wrapt/pytest9-compat.patch b/pkgs/development/python-modules/wrapt/pytest9-compat.patch
new file mode 100644
index 000000000000..8ce0b26f5b84
--- /dev/null
+++ b/pkgs/development/python-modules/wrapt/pytest9-compat.patch
@@ -0,0 +1,59 @@
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 318d226..0a79281 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -18,28 +18,29 @@ def construct_dummy(path, parent):
+     else:
+         return DummyCollector(path, parent=parent)
+ 
+-def pytest_pycollect_makemodule(path, parent):
+-    if '_py33' in path.basename and version < (3, 3):
+-        return construct_dummy(path, parent)
+-    if '_py34' in path.basename and version < (3, 4):
+-        return construct_dummy(path, parent)
+-    if '_py35' in path.basename and version < (3, 5):
+-        return construct_dummy(path, parent)
+-    if '_py36' in path.basename and version < (3, 6):
+-        return construct_dummy(path, parent)
+-    if '_py37' in path.basename and version < (3, 7):
+-        return construct_dummy(path, parent)
+-    if '_py38' in path.basename and version < (3, 8):
+-        return construct_dummy(path, parent)
+-    if '_py39' in path.basename and version < (3, 9):
+-        return construct_dummy(path, parent)
+-    if '_py310' in path.basename and version < (3, 10):
+-        return construct_dummy(path, parent)
+-    if '_py311' in path.basename and version < (3, 11):
+-        return construct_dummy(path, parent)
+-    if '_py312' in path.basename and version < (3, 12):
+-        return construct_dummy(path, parent)
+-    if '_py3' in path.basename and version < (3, 0):
+-        return construct_dummy(path, parent)
+-    if '_py2' in path.basename and version >= (3, 0):
+-        return construct_dummy(path, parent)
++def pytest_pycollect_makemodule(module_path, parent):
++    name = module_path.name
++    if '_py33' in name and version < (3, 3):
++        return construct_dummy(module_path, parent)
++    if '_py34' in name and version < (3, 4):
++        return construct_dummy(module_path, parent)
++    if '_py35' in name and version < (3, 5):
++        return construct_dummy(module_path, parent)
++    if '_py36' in name and version < (3, 6):
++        return construct_dummy(module_path, parent)
++    if '_py37' in name and version < (3, 7):
++        return construct_dummy(module_path, parent)
++    if '_py38' in name and version < (3, 8):
++        return construct_dummy(module_path, parent)
++    if '_py39' in name and version < (3, 9):
++        return construct_dummy(module_path, parent)
++    if '_py310' in name and version < (3, 10):
++        return construct_dummy(module_path, parent)
++    if '_py311' in name and version < (3, 11):
++        return construct_dummy(module_path, parent)
++    if '_py312' in name and version < (3, 12):
++        return construct_dummy(module_path, parent)
++    if '_py3' in name and version < (3, 0):
++        return construct_dummy(module_path, parent)
++    if '_py2' in name and version >= (3, 0):
++        return construct_dummy(module_path, parent)
