From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python3Packages.cle: 9.2.154 -> 10.0.4
Date: Thu, 20 Aug 2026 23:03:10 +0000
Message-ID: <554851.patch.8685655359fc@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/8685655359fcd32f418a03b9e324d1047a354771
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the matching binaries tag and a writable test home. Keep PDB support
opt-in because pyxdia bundles an unfree DIA runtime.

https://github.com/angr/cle/releases/tag/v10.0.4

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/cle/default.nix            | 93 +++++++++++--------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index fa07d7d0cd77..fe2ff3188721 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -1,85 +1,98 @@
 {
   lib,
   archinfo,
+  arpy,
   buildPythonPackage,
   cart,
-  cffi,
   fetchFromGitHub,
+  minidump,
   pefile,
   pyelftools,
   pytestCheckHook,
   pyvex,
+  pyxbe,
+  pyxdia,
+  pythonOlder,
   setuptools,
   sortedcontainers,
-  nix-update-script,
+  uefi-firmware,
+  writableTmpDirAsHomeHook,
 }:
 
-let
-  # The binaries are following the argr projects release cycle
-  version = "9.2.154";
-
-  # Binary files from https://github.com/angr/binaries (only used for testing and only here)
-  binaries = fetchFromGitHub {
-    owner = "angr";
-    repo = "binaries";
-    tag = "v${version}";
-    hash = "sha256-XXJBySIT3ylK1nd3suP2bq4bVSVah/1XhOmkEONbCoY=";
-  };
-in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cle";
-  inherit version;
+  # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
+  # nixpkgs-update: no auto update
+  version = "10.0.4";
   pyproject = true;
 
+  disabled = pythonOlder "3.12";
+
   src = fetchFromGitHub {
     owner = "angr";
     repo = "cle";
-    tag = "v${version}";
-    hash = "sha256-rWbZzm5hWi/C+te8zeQChxqYHO0S795tJ6Znocq9TTs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SjPIjxB7JdWn734FaeRw3ytv8Qc86DD0t7wuWiUxnQ8=";
   };
 
+  pythonRelaxDeps = [ "arpy" ];
+
+  # pyxdia bundles Microsoft's unfree DIA runtime, so keep PDB support opt-in.
+  pythonRemoveDeps = [ "pyxdia" ];
+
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
     sortedcontainers
+    uefi-firmware
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies.pdb = [ pyxdia ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
-  # Place test binaries in the right location (location is hard-coded in the tests)
-  preCheck = ''
-    export HOME=$TMPDIR
-    cp -r ${binaries} $HOME/binaries
-  '';
+  preCheck =
+    let
+      binaries = fetchFromGitHub {
+        owner = "angr";
+        repo = "binaries";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-EfmNEokXDCbiBpxQLhM1XG2hI/+n+QIFS3eNlEMdbe4=";
+      };
+    in
+    ''
+      ln -s ${binaries} ../binaries
+    '';
 
   disabledTests = [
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
+    # Require the optional unfree pyxdia dependency.
+    "test_debug_symbol_paths_flat_layout"
+    "test_debug_symbol_paths_multiple_paths"
+    "test_debug_symbol_paths_nonexistent_path"
+    "test_debug_symbol_paths_symbol_store_layout"
+    "test_pdb"
   ];
 
   pythonImportsCheck = [ "cle" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Python loader for many binary formats";
     homepage = "https://github.com/angr/cle";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
+    ];
   };
-}
+})
