From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.python-constraint: fix metadata error, replace rec with finalAttrs
Date: Tue, 06 Oct 2026 23:23:44 +0000
Message-ID: <571099.patch.1d1a508cd17b@nixpkgs.nixlore.dev>
In-Reply-To: <571099@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099/commits/1d1a508cd17b53bd7d792d75e8aa5e2658ff2271
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-constraint/default.nix             | 51 -------------------
 .../python-constraint2/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 53 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-constraint/default.nix
 create mode 100644 pkgs/development/python-modules/python-constraint2/default.nix

diff --git a/pkgs/development/python-modules/python-constraint/default.nix b/pkgs/development/python-modules/python-constraint/default.nix
deleted file mode 100644
index 8d077559b5ad..000000000000
--- a/pkgs/development/python-modules/python-constraint/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  poetry-core,
-  cython,
-  # Check inputs
-  pytestCheckHook,
-  pytest-cov-stub,
-  tomli,
-  pep440,
-}:
-
-buildPythonPackage rec {
-  pname = "python-constraint";
-  version = "2.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "python-constraint";
-    repo = "python-constraint";
-    tag = version;
-    hash = "sha256-VTecK82VSDoUOkPnuC+PnQYPjPBsaPeWCqm2st6Wwvg=";
-  };
-
-  build-system = [
-    setuptools
-    poetry-core
-    cython
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-    tomli
-    pep440
-  ];
-
-  disabledTestPaths = [
-    "tests/test_util_benchmark.py"
-  ];
-
-  meta = {
-    description = "Constraint Solving Problem resolver for Python";
-    homepage = "https://labix.org/doc/constraint/";
-    downloadPage = "https://github.com/python-constraint/python-constraint/releases";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-constraint2/default.nix b/pkgs/development/python-modules/python-constraint2/default.nix
new file mode 100644
index 000000000000..07e5399f5a7f
--- /dev/null
+++ b/pkgs/development/python-modules/python-constraint2/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  poetry-core,
+  cython,
+  # Check inputs
+  pytestCheckHook,
+  pytest-cov-stub,
+  tomli,
+  pep440,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-constraint2";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-constraint";
+    repo = "python-constraint";
+    tag = finalAttrs.version;
+    hash = "sha256-VTecK82VSDoUOkPnuC+PnQYPjPBsaPeWCqm2st6Wwvg=";
+  };
+
+  build-system = [
+    setuptools
+    poetry-core
+    cython
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    tomli
+    pep440
+  ];
+
+  disabledTestPaths = [
+    "tests/test_util_benchmark.py"
+  ];
+
+  meta = {
+    description = "Constraint Solving Problem resolver for Python";
+    homepage = "https://labix.org/doc/constraint/";
+    downloadPage = "https://github.com/python-constraint/python-constraint/releases";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d47070fb7594..cec6bae6180b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -629,6 +629,7 @@ mapAliases {
   python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
   python-broadlink = throw "python-broadlink was removed because Home Assistant switched to broadlink-async"; # added 2025-07-03
   python-clementine-remote = throw "'python-clementine-remote' was removed because Home Assistant dropped the integration"; # Added 2026-06-04
+  python-constraint = python-constraint2; # added 2026-10-20
   python-djvulibre = djvulibre-python; # Added 2026-08-07
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1afc7fbb722f..d63213ca0265 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16915,7 +16915,7 @@ self: super: with self; {
 
   python-coinmarketcap = callPackage ../development/python-modules/python-coinmarketcap { };
 
-  python-constraint = callPackage ../development/python-modules/python-constraint { };
+  python-constraint2 = callPackage ../development/python-modules/python-constraint2 { };
 
   python-creole = callPackage ../development/python-modules/python-creole { };
 
