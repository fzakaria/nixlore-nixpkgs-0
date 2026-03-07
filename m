From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wrapt: 1.17.2 -> 2.1.2
Date: Sat, 07 Mar 2026 09:09:00 +0000
Message-ID: <497496.patch.f1454b4f6449@nixpkgs.nixlore.dev>
In-Reply-To: <497496@nixpkgs.nixlore.dev>
References: <497496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497496/commits/f1454b4f6449724ce413883d89494f000fe9fbea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GrahamDumpleton/wrapt/releases/tag/2.1.2
---
 .../python-modules/wrapt/default.nix          |  7 +--
 .../python-modules/wrapt/pytest9-compat.patch | 59 -------------------
 2 files changed, 3 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wrapt/pytest9-compat.patch

diff --git a/pkgs/development/python-modules/wrapt/default.nix b/pkgs/development/python-modules/wrapt/default.nix
index 4f947d1c42d6..e9c1a8b9dafa 100644
--- a/pkgs/development/python-modules/wrapt/default.nix
+++ b/pkgs/development/python-modules/wrapt/default.nix
@@ -10,18 +10,16 @@
 
 buildPythonPackage rec {
   pname = "wrapt";
-  version = "1.17.2";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GrahamDumpleton";
     repo = "wrapt";
     tag = version;
-    hash = "sha256-QduT5bncXi4LeI034h5Pqtwybru0QcQIYI7cMchLy7c=";
+    hash = "sha256-9qXlljAcbV9pggqukPSskPge4YXujCrG0EFSXYHXKAw=";
   };
 
-  patches = [ ./pytest9-compat.patch ];
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
@@ -41,6 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Module for decorators, wrappers and monkey patching";
     homepage = "https://github.com/GrahamDumpleton/wrapt";
+    changelog = "https://github.com/GrahamDumpleton/wrapt/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/wrapt/pytest9-compat.patch b/pkgs/development/python-modules/wrapt/pytest9-compat.patch
deleted file mode 100644
index 8ce0b26f5b84..000000000000
--- a/pkgs/development/python-modules/wrapt/pytest9-compat.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/tests/conftest.py b/tests/conftest.py
-index 318d226..0a79281 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -18,28 +18,29 @@ def construct_dummy(path, parent):
-     else:
-         return DummyCollector(path, parent=parent)
- 
--def pytest_pycollect_makemodule(path, parent):
--    if '_py33' in path.basename and version < (3, 3):
--        return construct_dummy(path, parent)
--    if '_py34' in path.basename and version < (3, 4):
--        return construct_dummy(path, parent)
--    if '_py35' in path.basename and version < (3, 5):
--        return construct_dummy(path, parent)
--    if '_py36' in path.basename and version < (3, 6):
--        return construct_dummy(path, parent)
--    if '_py37' in path.basename and version < (3, 7):
--        return construct_dummy(path, parent)
--    if '_py38' in path.basename and version < (3, 8):
--        return construct_dummy(path, parent)
--    if '_py39' in path.basename and version < (3, 9):
--        return construct_dummy(path, parent)
--    if '_py310' in path.basename and version < (3, 10):
--        return construct_dummy(path, parent)
--    if '_py311' in path.basename and version < (3, 11):
--        return construct_dummy(path, parent)
--    if '_py312' in path.basename and version < (3, 12):
--        return construct_dummy(path, parent)
--    if '_py3' in path.basename and version < (3, 0):
--        return construct_dummy(path, parent)
--    if '_py2' in path.basename and version >= (3, 0):
--        return construct_dummy(path, parent)
-+def pytest_pycollect_makemodule(module_path, parent):
-+    name = module_path.name
-+    if '_py33' in name and version < (3, 3):
-+        return construct_dummy(module_path, parent)
-+    if '_py34' in name and version < (3, 4):
-+        return construct_dummy(module_path, parent)
-+    if '_py35' in name and version < (3, 5):
-+        return construct_dummy(module_path, parent)
-+    if '_py36' in name and version < (3, 6):
-+        return construct_dummy(module_path, parent)
-+    if '_py37' in name and version < (3, 7):
-+        return construct_dummy(module_path, parent)
-+    if '_py38' in name and version < (3, 8):
-+        return construct_dummy(module_path, parent)
-+    if '_py39' in name and version < (3, 9):
-+        return construct_dummy(module_path, parent)
-+    if '_py310' in name and version < (3, 10):
-+        return construct_dummy(module_path, parent)
-+    if '_py311' in name and version < (3, 11):
-+        return construct_dummy(module_path, parent)
-+    if '_py312' in name and version < (3, 12):
-+        return construct_dummy(module_path, parent)
-+    if '_py3' in name and version < (3, 0):
-+        return construct_dummy(module_path, parent)
-+    if '_py2' in name and version >= (3, 0):
-+        return construct_dummy(module_path, parent)
