From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.cle: 9.2.154 -> 10.0.3
Date: Mon, 12 Oct 2026 09:56:32 +0000
Message-ID: <573135.patch.b7e3347835e4@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/b7e3347835e417e7212426d87911d668dc71c570
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cle/default.nix            | 40 ++++++++++---------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index fa07d7d0cd77..7db3764da97d 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -1,32 +1,37 @@
 {
   lib,
   archinfo,
+  arpy,
   buildPythonPackage,
   cart,
   cffi,
   fetchFromGitHub,
+  minidump,
   pefile,
   pyelftools,
   pytestCheckHook,
   pyvex,
+  pyxbe,
+  pyxdia,
   setuptools,
   sortedcontainers,
+  uefi-firmware,
   nix-update-script,
 }:
 
 let
   # The binaries are following the argr projects release cycle
-  version = "9.2.154";
+  version = "10.0.3";
 
   # Binary files from https://github.com/angr/binaries (only used for testing and only here)
   binaries = fetchFromGitHub {
     owner = "angr";
     repo = "binaries";
     tag = "v${version}";
-    hash = "sha256-XXJBySIT3ylK1nd3suP2bq4bVSVah/1XhOmkEONbCoY=";
+    hash = "sha256-dFzB8ioQh9RxIw1+J7NF1LQBRfyuzNvM0gD7Y+ifgUk=";
   };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cle";
   inherit version;
   pyproject = true;
@@ -34,20 +39,25 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "angr";
     repo = "cle";
-    tag = "v${version}";
-    hash = "sha256-rWbZzm5hWi/C+te8zeQChxqYHO0S795tJ6Znocq9TTs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BCK7UfkLXczr61xWpHcgh5U/6TZ2gtxLnzkGTEZbL20=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     archinfo
+    arpy
     cart
     cffi
+    minidump
     pefile
     pyelftools
     pyvex
+    pyxbe
+    pyxdia
     sortedcontainers
+    uefi-firmware
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -58,19 +68,11 @@ buildPythonPackage rec {
     cp -r ${binaries} $HOME/binaries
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
+  # pythonRelaxDeps is resulting in a sed error
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"arpy==1.1.1"' '"arpy"'
+  '';
 
   pythonImportsCheck = [ "cle" ];
 
@@ -82,4 +84,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
