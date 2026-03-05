From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.cle: 9.2.154 -> 9.2.204
Date: Thu, 05 Mar 2026 12:05:50 +0000
Message-ID: <496866.patch.1d285e792dae@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/1d285e792daec219583f1ebcde56a1994dcb8894
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cle/default.nix            | 90 +++++++++++++------
 1 file changed, 61 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index fa07d7d0cd77..63d2de17a29f 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -1,29 +1,43 @@
 {
   lib,
-  archinfo,
   buildPythonPackage,
-  cart,
-  cffi,
   fetchFromGitHub,
+  # build inputs
+  setuptools,
+  # dependencies
+  archinfo,
+  arpy,
+  cart,
+  minidump,
   pefile,
   pyelftools,
-  pytestCheckHook,
   pyvex,
-  setuptools,
+  pyxbe,
+  pyxdia,
   sortedcontainers,
-  nix-update-script,
+  uefi-firmware-parser,
+  # check inputs
+  pytestCheckHook,
+  cffi,
+  pypcode,
+  pytest-xdist,
+  # docs
+  sphinxHook,
+  furo,
+  myst-parser,
+  sphinx-autodoc-typehints,
 }:
 
 let
   # The binaries are following the argr projects release cycle
-  version = "9.2.154";
+  version = "9.2.204";
 
   # Binary files from https://github.com/angr/binaries (only used for testing and only here)
   binaries = fetchFromGitHub {
     owner = "angr";
     repo = "binaries";
     tag = "v${version}";
-    hash = "sha256-XXJBySIT3ylK1nd3suP2bq4bVSVah/1XhOmkEONbCoY=";
+    hash = "sha256-c6weHSSGhGmjjhkotELxCXhV+ACe5ub7T28hoVWM3aE=";
   };
 in
 buildPythonPackage rec {
@@ -31,51 +45,69 @@ buildPythonPackage rec {
   inherit version;
   pyproject = true;
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "angr";
     repo = "cle";
     tag = "v${version}";
-    hash = "sha256-rWbZzm5hWi/C+te8zeQChxqYHO0S795tJ6Znocq9TTs=";
+    hash = "sha256-1a/zbQJReCaZxP3VpBI+5RRihthkYf0jtlA6thGRozc=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     archinfo
+    arpy
     cart
-    cffi
+    minidump
     pefile
     pyelftools
     pyvex
+    pyxbe
+    pyxdia
     sortedcontainers
+    uefi-firmware-parser
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    pcode = [ pypcode ];
+  };
+
+  pythonRelaxDeps = [
+    "arpy"
+  ];
+
+  nativeBuildInputs = [
+    sphinxHook
+    furo
+    myst-parser
+    sphinx-autodoc-typehints
+  ];
+
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    cffi
+    pytest-xdist
+  ]
+  ++ optional-dependencies.pcode;
 
   # Place test binaries in the right location (location is hard-coded in the tests)
   preCheck = ''
-    export HOME=$TMPDIR
-    cp -r ${binaries} $HOME/binaries
+    cp -r ${binaries} $TMPDIR/binaries
   '';
 
-  disabledTests = [
-    # PPC tests seems to fails
-    "test_ppc_rel24_relocation"
-    "test_ppc_addr16_ha_relocation"
-    "test_ppc_addr16_lo_relocation"
-    "test_plt_full_relro"
-    # Test fails
-    "test_tls_pe_incorrect_tls_data_start"
-    "test_x86"
-    "test_x86_64"
-    # The required parts is not present on Nix
-    "test_remote_file_map"
-  ];
-
   pythonImportsCheck = [ "cle" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Python loader for many binary formats";
     homepage = "https://github.com/angr/cle";
