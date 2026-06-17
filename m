From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.pylbfgs: rename from dedupe-pylbfgs
Date: Wed, 17 Jun 2026 20:52:16 +0000
Message-ID: <532778.patch.12efcad24343@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/12efcad2434397f97efdf7cde247d9c9ad371432
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is pylbfgs.
---
 .../python-modules/dedupe-pylbfgs/default.nix | 63 -------------------
 .../dedupe-pylbfgs/tests-numpy-2.4.patch      | 25 --------
 .../pyhacrf-datamade/default.nix              |  4 +-
 .../python-modules/pylbfgs/default.nix        | 63 +++++++++++++++++++
 .../pylbfgs/tests-numpy-2.4.patch             | 25 ++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 7 files changed, 93 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dedupe-pylbfgs/default.nix
 delete mode 100644 pkgs/development/python-modules/dedupe-pylbfgs/tests-numpy-2.4.patch
 create mode 100644 pkgs/development/python-modules/pylbfgs/default.nix
 create mode 100644 pkgs/development/python-modules/pylbfgs/tests-numpy-2.4.patch

diff --git a/pkgs/development/python-modules/dedupe-pylbfgs/default.nix b/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
deleted file mode 100644
index 738177ec8106..000000000000
--- a/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  cython,
-  numpy,
-  setuptools,
-
-  # tests
-  pytest-cov-stub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "dedupe-pylbfgs";
-  version = "0.2.0.16";
-  pyproject = true;
-
-  # NOTE: This is a fork of larsmans/pylbfgs maintained by dedupeio
-  src = fetchFromGitHub {
-    owner = "dedupeio";
-    repo = "pylbfgs";
-    tag = version;
-    hash = "sha256-H416dgZQxyqsnhmlK5keW8cJWY6gea4mebVuP0IEVOU=";
-  };
-
-  patches = [
-    ./tests-numpy-2.4.patch # https://github.com/dedupeio/pylbfgs/pull/52
-  ];
-
-  build-system = [
-    cython
-    numpy
-    setuptools
-  ];
-
-  dependencies = [
-    numpy
-  ];
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  # Prevent importing from source during test collection (only $out has compiled extensions)
-  preCheck = ''
-    rm -rf lbfgs
-  '';
-
-  pythonImportsCheck = [
-    "lbfgs"
-  ];
-
-  meta = {
-    description = "Python wrapper for L-BFGS and OWL-QN optimization algorithms";
-    homepage = "https://github.com/dedupeio/pylbfgs";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ daniel-fahey ];
-  };
-}
diff --git a/pkgs/development/python-modules/dedupe-pylbfgs/tests-numpy-2.4.patch b/pkgs/development/python-modules/dedupe-pylbfgs/tests-numpy-2.4.patch
deleted file mode 100644
index d90dbc0a69e5..000000000000
--- a/pkgs/development/python-modules/dedupe-pylbfgs/tests-numpy-2.4.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/tests/test_lbfgs.py b/tests/test_lbfgs.py
-index 1af91ef..65e2da9 100644
---- a/tests/test_lbfgs.py
-+++ b/tests/test_lbfgs.py
-@@ -28,16 +28,16 @@ class TestOWLQN:
- 
-     def test_owl_line_search_default(self):
-         def f(x, g, *args):
--            g[0] = 2 * x
--            return x ** 2
-+            g[0] = 2 * x[0]
-+            return x[0] ** 2
- 
-         with pytest.warns(UserWarning, match="OWL-QN"):
-             xmin = fmin_lbfgs(f, 100., orthantwise_c=1)
-     
-     def test_owl_line_search_warning_explicit(self):
-         def f(x, g, *args):
--            g[0] = 2 * x
--            return x ** 2
-+            g[0] = 2 * x[0]
-+            return x[0] ** 2
- 
-         with pytest.warns(UserWarning, match="OWL-QN"):
-             xmin = fmin_lbfgs(f, 100., orthantwise_c=1, line_search='default')
diff --git a/pkgs/development/python-modules/pyhacrf-datamade/default.nix b/pkgs/development/python-modules/pyhacrf-datamade/default.nix
index db850e5809ff..abe4ed7b0f0f 100644
--- a/pkgs/development/python-modules/pyhacrf-datamade/default.nix
+++ b/pkgs/development/python-modules/pyhacrf-datamade/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 
   # dependencies
-  dedupe-pylbfgs,
+  pylbfgs,
 
   # tests
   pytestCheckHook,
@@ -37,7 +37,7 @@ buildPythonPackage {
   ];
 
   dependencies = [
-    dedupe-pylbfgs
+    pylbfgs
     numpy
   ];
 
diff --git a/pkgs/development/python-modules/pylbfgs/default.nix b/pkgs/development/python-modules/pylbfgs/default.nix
new file mode 100644
index 000000000000..07dba43c1d0b
--- /dev/null
+++ b/pkgs/development/python-modules/pylbfgs/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  numpy,
+  setuptools,
+
+  # tests
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pylbfgs";
+  version = "0.2.0.16";
+  pyproject = true;
+
+  # NOTE: This is a fork of larsmans/pylbfgs maintained by dedupeio
+  src = fetchFromGitHub {
+    owner = "dedupeio";
+    repo = "pylbfgs";
+    tag = version;
+    hash = "sha256-H416dgZQxyqsnhmlK5keW8cJWY6gea4mebVuP0IEVOU=";
+  };
+
+  patches = [
+    ./tests-numpy-2.4.patch # https://github.com/dedupeio/pylbfgs/pull/52
+  ];
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  # Prevent importing from source during test collection (only $out has compiled extensions)
+  preCheck = ''
+    rm -rf lbfgs
+  '';
+
+  pythonImportsCheck = [
+    "lbfgs"
+  ];
+
+  meta = {
+    description = "Python wrapper for L-BFGS and OWL-QN optimization algorithms";
+    homepage = "https://github.com/dedupeio/pylbfgs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daniel-fahey ];
+  };
+}
diff --git a/pkgs/development/python-modules/pylbfgs/tests-numpy-2.4.patch b/pkgs/development/python-modules/pylbfgs/tests-numpy-2.4.patch
new file mode 100644
index 000000000000..d90dbc0a69e5
--- /dev/null
+++ b/pkgs/development/python-modules/pylbfgs/tests-numpy-2.4.patch
@@ -0,0 +1,25 @@
+diff --git a/tests/test_lbfgs.py b/tests/test_lbfgs.py
+index 1af91ef..65e2da9 100644
+--- a/tests/test_lbfgs.py
++++ b/tests/test_lbfgs.py
+@@ -28,16 +28,16 @@ class TestOWLQN:
+ 
+     def test_owl_line_search_default(self):
+         def f(x, g, *args):
+-            g[0] = 2 * x
+-            return x ** 2
++            g[0] = 2 * x[0]
++            return x[0] ** 2
+ 
+         with pytest.warns(UserWarning, match="OWL-QN"):
+             xmin = fmin_lbfgs(f, 100., orthantwise_c=1)
+     
+     def test_owl_line_search_warning_explicit(self):
+         def f(x, g, *args):
+-            g[0] = 2 * x
+-            return x ** 2
++            g[0] = 2 * x[0]
++            return x[0] ** 2
+ 
+         with pytest.warns(UserWarning, match="OWL-QN"):
+             xmin = fmin_lbfgs(f, 100., orthantwise_c=1, line_search='default')
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 914dc3073626..60886810b4cb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -165,6 +165,7 @@ mapAliases {
   datatable = throw "'datatable' has been removed due to lack of upstream maintenance"; # added 2026-02-02
   dateutil = throw "'dateutil' has been renamed to/replaced by 'python-dateutil'"; # Converted to throw 2025-10-29
   debian = throw "'debian' has been renamed to/replaced by 'python-debian'"; # Converted to throw 2025-10-29
+  dedupe-pylbfgs = pylbfgs; # added 2026-06-28
   deepsearch-glm = throw "'deepsearch-glm' has been removed due to lack of upstream maintenance"; # Added 2025-03-04
   dictpath = throw "'dictpath' has been renamed to/replaced by 'pathable'"; # Converted to throw 2025-10-29
   diff_cover = throw "'diff_cover' has been renamed to/replaced by 'diff-cover'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24f791c3e035..9cd1c0b0c16b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4135,8 +4135,6 @@ self: super: with self; {
 
   dedupe-levenshtein-search = callPackage ../development/python-modules/dedupe-levenshtein-search { };
 
-  dedupe-pylbfgs = callPackage ../development/python-modules/dedupe-pylbfgs { };
-
   deebot-client = callPackage ../development/python-modules/deebot-client { };
 
   deemix = callPackage ../development/python-modules/deemix { };
@@ -14850,6 +14848,8 @@ self: super: with self; {
 
   pylaunches = callPackage ../development/python-modules/pylaunches { };
 
+  pylbfgs = callPackage ../development/python-modules/pylbfgs { };
+
   pyld = callPackage ../development/python-modules/pyld { };
 
   pyldavis = callPackage ../development/python-modules/pyldavis { };
