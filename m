From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.aspell-python-py3: rename from aspell-python
Date: Wed, 17 Jun 2026 20:51:23 +0000
Message-ID: <532778.patch.b21d0c873967@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/b21d0c873967fce2506f7379b3a3a34cd637e183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is aspell-python-py3.
---
 pkgs/by-name/co/codespell/package.nix         |  2 +-
 .../aspell-python-py3/default.nix             | 51 +++++++++++++++++++
 .../python-modules/aspell-python/default.nix  | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 54 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/python-modules/aspell-python-py3/default.nix
 delete mode 100644 pkgs/development/python-modules/aspell-python/default.nix

diff --git a/pkgs/by-name/co/codespell/package.nix b/pkgs/by-name/co/codespell/package.nix
index d033c7beb9f7..7478cf94b047 100644
--- a/pkgs/by-name/co/codespell/package.nix
+++ b/pkgs/by-name/co/codespell/package.nix
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with python3.pkgs; [
-    aspell-python
+    aspell-python-py3
     chardet
     pytestCheckHook
     pytest-cov-stub
diff --git a/pkgs/development/python-modules/aspell-python-py3/default.nix b/pkgs/development/python-modules/aspell-python-py3/default.nix
new file mode 100644
index 000000000000..a7ed13759267
--- /dev/null
+++ b/pkgs/development/python-modules/aspell-python-py3/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  aspell,
+  aspellDicts,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "aspell-python-py3";
+  version = "1.15";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "aspell-python-py3";
+    inherit version;
+    extension = "tar.bz2";
+    hash = "sha256-IEKRDmQY5fOH9bQk0dkUAy7UzpBOoZW4cNtVvLMcs40=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ aspell ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    export ASPELL_CONF="dict-dir ${aspellDicts.en}/lib/aspell"
+    export HOME=$(mktemp -d)
+  '';
+
+  enabledTestPaths = [ "test/unittests.py" ];
+
+  disabledTests = [
+    # https://github.com/WojciechMula/aspell-python/issues/22
+    "test_add"
+    "test_get"
+    "test_saveall"
+  ];
+
+  pythonImportsCheck = [ "aspell" ];
+
+  meta = {
+    description = "Python wrapper for aspell (C extension and Python version)";
+    homepage = "https://github.com/WojciechMula/aspell-python";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/aspell-python/default.nix b/pkgs/development/python-modules/aspell-python/default.nix
deleted file mode 100644
index 4bc47fe3bd51..000000000000
--- a/pkgs/development/python-modules/aspell-python/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  aspell,
-  aspellDicts,
-  buildPythonPackage,
-  fetchPypi,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "aspell-python";
-  version = "1.15";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "aspell-python-py3";
-    inherit version;
-    extension = "tar.bz2";
-    hash = "sha256-IEKRDmQY5fOH9bQk0dkUAy7UzpBOoZW4cNtVvLMcs40=";
-  };
-
-  build-system = [ setuptools ];
-
-  buildInputs = [ aspell ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export ASPELL_CONF="dict-dir ${aspellDicts.en}/lib/aspell"
-    export HOME=$(mktemp -d)
-  '';
-
-  enabledTestPaths = [ "test/unittests.py" ];
-
-  disabledTests = [
-    # https://github.com/WojciechMula/aspell-python/issues/22
-    "test_add"
-    "test_get"
-    "test_saveall"
-  ];
-
-  pythonImportsCheck = [ "aspell" ];
-
-  meta = {
-    description = "Python wrapper for aspell (C extension and Python version)";
-    homepage = "https://github.com/WojciechMula/aspell-python";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6b6947956b4..824f686e868c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -93,6 +93,7 @@ mapAliases {
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
   argon2_cffi = throw "'argon2_cffi' has been renamed to/replaced by 'argon2-cffi'"; # Converted to throw 2025-10-29
   asmog = throw "'asmog' has been removed because the service it polled is offline and the library has been unmaintained since 2019"; # Added 2026-06-04
+  aspell-python = aspell-python-py3; # added 2026-06-18
   aspy-refactor-imports = throw "'aspy-refactor-imports' has been renamed to/replaced by 'classify-imports'"; # Added 2026-05-22
   aspy-yaml = throw "'aspy-yaml' has been removed because the upstream repository was archived in 2020"; # Added 2026-06-04
   astropy-extension-helpers = extension-helpers; # Added 2025-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69d74691c137..39d190de381b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1397,7 +1397,7 @@ self: super: with self; {
 
   aspectlib = callPackage ../development/python-modules/aspectlib { };
 
-  aspell-python = callPackage ../development/python-modules/aspell-python { };
+  aspell-python-py3 = callPackage ../development/python-modules/aspell-python-py3 { };
 
   assay = callPackage ../development/python-modules/assay { };
 
