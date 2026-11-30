From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-sitemap: fix build
Date: Mon, 30 Nov 2026 10:06:34 +0000
Message-ID: <595494.patch.56e562786e06@nixpkgs.nixlore.dev>
In-Reply-To: <595494@nixpkgs.nixlore.dev>
References: <595494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595494/commits/56e562786e06ec7ca4d2c0ca2299acc0ce683439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit f1f16eabc1e23784c02394c66f5bc28ef0dfbab2)
---
 .../python-modules/sphinx-sitemap/default.nix |  17 +--
 .../sphinx-sitemap/fix-sphinx-sitemap.patch   | 105 ++++++++++++++++++
 2 files changed, 115 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/sphinx-sitemap/fix-sphinx-sitemap.patch

diff --git a/pkgs/development/python-modules/sphinx-sitemap/default.nix b/pkgs/development/python-modules/sphinx-sitemap/default.nix
index 344f4ad00680..6763d4962ba7 100644
--- a/pkgs/development/python-modules/sphinx-sitemap/default.nix
+++ b/pkgs/development/python-modules/sphinx-sitemap/default.nix
@@ -9,21 +9,24 @@
   defusedxml,
   pytestCheckHook,
 }:
-let
+buildPythonPackage (finalAttrs: {
   pname = "sphinx-sitemap";
   version = "2.9.0";
-in
-buildPythonPackage rec {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdillard";
     repo = "sphinx-sitemap";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TiR6F9wMWOGYexSKDzbSPPq0oiIDrZwSiO3a9DajL+0=";
   };
 
+  patches = [
+    # Remove once https://github.com/jdillard/sphinx-sitemap/pull/127 with new release is available
+    # not using fetchpatch as it is an unmerged pr
+    ./fix-sphinx-sitemap.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -38,10 +41,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/jdillard/sphinx-sitemap/releases/tag/${src.tag}";
+    changelog = "https://github.com/jdillard/sphinx-sitemap/releases/tag/${finalAttrs.src.tag}";
     description = "Sitemap generator for Sphinx";
     homepage = "https://github.com/jdillard/sphinx-sitemap";
     maintainers = with lib.maintainers; [ alejandrosame ];
     license = lib.licenses.mit;
   };
-}
+})
diff --git a/pkgs/development/python-modules/sphinx-sitemap/fix-sphinx-sitemap.patch b/pkgs/development/python-modules/sphinx-sitemap/fix-sphinx-sitemap.patch
new file mode 100644
index 000000000000..c2040ad7606f
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-sitemap/fix-sphinx-sitemap.patch
@@ -0,0 +1,105 @@
+From c8465d1121f8fa530a90536427848caaa5f519c5 Mon Sep 17 00:00:00 2001
+From: Steve Kowalik <steven@wedontsleep.org>
+Date: Thu, 19 Nov 2026 10:57:22 +1100
+Subject: [PATCH 1/2] Move git_setup fixture to conftest
+
+The git_setup fixture was duplicated into both test files, with the same
+content, move it into conftest, and also exclude .git from
+repo.index.add(), to support GitPython 3.2+ path validation.
+---
+ tests/conftest.py           | 10 ++++++++++
+ tests/test_parallel_mode.py |  9 ---------
+ tests/test_simple.py        |  9 ---------
+ 3 files changed, 10 insertions(+), 18 deletions(-)
+
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 5332dce..7ae660d 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -1,5 +1,7 @@
++import os
+ from pathlib import Path
+ 
++from git import Repo
+ import pytest
+ import sphinx
+ 
+@@ -22,3 +24,11 @@ def rootdir():
+         return path(__file__).parent.abspath() / "roots"
+ 
+     return Path(__file__).resolve().parent / "roots"
++
++
++@pytest.fixture(autouse=True, scope="function")
++def git_setup(app):
++    repo = Repo.init(app.srcdir)
++    repo.index.add([p for p in os.listdir(app.srcdir) if p != ".git"])
++    repo.index.commit("test: creating git record for files")
++    yield
+diff --git a/tests/test_parallel_mode.py b/tests/test_parallel_mode.py
+index 88fc4fd..0a1e480 100644
+--- a/tests/test_parallel_mode.py
++++ b/tests/test_parallel_mode.py
+@@ -2,15 +2,6 @@
+ from xml.etree import ElementTree as etree
+ 
+ import pytest
+-from git import Repo
+-
+-
+-@pytest.fixture(autouse=True, scope="function")
+-def git_setup(app):
+-    repo = Repo.init(app.srcdir)
+-    repo.index.add(os.listdir(app.srcdir))
+-    repo.index.commit("test: creating git record for files")
+-    yield
+ 
+ 
+ @pytest.mark.sphinx(
+diff --git a/tests/test_simple.py b/tests/test_simple.py
+index bd58268..25ae841 100644
+--- a/tests/test_simple.py
++++ b/tests/test_simple.py
+@@ -2,15 +2,6 @@
+ from xml.etree import ElementTree as etree
+ 
+ import pytest
+-from git import Repo
+-
+-
+-@pytest.fixture(autouse=True, scope="function")
+-def git_setup(app):
+-    repo = Repo.init(app.srcdir)
+-    repo.index.add(os.listdir(app.srcdir))
+-    repo.index.commit("test: creating git record for files")
+-    yield
+ 
+ 
+ @pytest.mark.sphinx(
+
+From 223637b3f80f518911768ce9e80c1a975fd1e858 Mon Sep 17 00:00:00 2001
+From: "pre-commit-ci[bot]"
+ <66853113+pre-commit-ci[bot]@users.noreply.github.com>
+Date: Wed, 18 Nov 2026 23:59:34 +0000
+Subject: [PATCH 2/2] [pre-commit.ci] auto fixes from pre-commit.com hooks
+
+for more information, see https://pre-commit.ci
+---
+ tests/conftest.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 7ae660d..e78e8aa 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -1,9 +1,9 @@
+ import os
+ from pathlib import Path
+ 
+-from git import Repo
+ import pytest
+ import sphinx
++from git import Repo
+ 
+ pytest_plugins = "sphinx.testing.fixtures"
+ # Exclude 'roots' dirs for pytest test collector
