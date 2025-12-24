From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myhdl: unstable-2022-04-26 -> 0.11.51
Date: Wed, 24 Dec 2025 13:30:55 +0000
Message-ID: <473855.patch.c3316e1d87ce@nixpkgs.nixlore.dev>
In-Reply-To: <473855@nixpkgs.nixlore.dev>
References: <473855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473855/commits/c3316e1d87ce567ae21cb25e35169b479a830102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/myhdl/default.nix          | 93 +++++++++++++------
 1 file changed, 67 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/myhdl/default.nix b/pkgs/development/python-modules/myhdl/default.nix
index d51d9d86d1ad..22cc2af4893b 100644
--- a/pkgs/development/python-modules/myhdl/default.nix
+++ b/pkgs/development/python-modules/myhdl/default.nix
@@ -1,46 +1,87 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
-  iverilog,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # tests
   ghdl,
-  pytest,
-  pytest-xdist,
+  iverilog,
+  pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "myhdl";
-  # The stable version is from 2019 and it doesn't pass tests
-  version = "unstable-2022-04-26";
-  format = "setuptools";
-  # The pypi src doesn't contain the ci script used in checkPhase
-  src = fetchFromGitHub {
-    owner = "myhdl";
-    repo = "myhdl";
-    rev = "1a4f5cd4e9de2e7bbf1053c3c2bc9526b5cc524a";
-    hash = "sha256-Tgoem88Y6AhlCKVhMm0Khg6GPcrEktYOqV8xcMaNkl4=";
+  version = "0.11.51";
+  pyproject = true;
+
+  # No recent tags on GitHub
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nZEdYLRjk2rgS3byc4iu9oJazodnoNg63MBUMasGZiw=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
-    pytest
-    pytest-xdist
-    iverilog
     ghdl
+    iverilog
+    pytestCheckHook
   ];
+
+  enabledTestPaths = [
+    "myhdl/test"
+  ];
+
+  disabledTestPaths = [
+    # myhdl.CosimulationError: Premature simulation end
+    # ----------------------------- Captured stdout call -----------------------------
+    # binaryOps.o: Program not runnable, 2 errors.
+    # ----------------------------- Captured stderr call -----------------------------
+    # ../../../../cosimulation/icarus/myhdl.vpi: Unable to find module file `../../../../cosimulation/icarus/myhdl.vpi' or `../../../../cosimulation/icarus/myhdl.vpi.vpi'.
+    # tb_binaryOps.v:24: Error: System task/function $from_myhdl() is not defined by any module.
+    # tb_binaryOps.v:29: Error: System task/function $to_myhdl() is not defined by any module.
+    "myhdl/test/conversion/toVerilog/test_GrayInc.py"
+    "myhdl/test/conversion/toVerilog/test_RandomScrambler.py"
+    "myhdl/test/conversion/toVerilog/test_always_comb.py"
+    "myhdl/test/conversion/toVerilog/test_beh.py"
+    "myhdl/test/conversion/toVerilog/test_bin2gray.py"
+    "myhdl/test/conversion/toVerilog/test_dec.py"
+    "myhdl/test/conversion/toVerilog/test_edge.py"
+    "myhdl/test/conversion/toVerilog/test_fsm.py"
+    "myhdl/test/conversion/toVerilog/test_hec.py"
+    "myhdl/test/conversion/toVerilog/test_inc.py"
+    "myhdl/test/conversion/toVerilog/test_loops.py"
+    "myhdl/test/conversion/toVerilog/test_misc.py"
+    "myhdl/test/conversion/toVerilog/test_ops.py"
+    "myhdl/test/conversion/toVerilog/test_ram.py"
+    "myhdl/test/conversion/toVerilog/test_rom.py"
+  ];
+
+  disabledTests = [
+    # myhdl.CosimulationError: Premature simulation end
+    # ----------------------------- Captured stdout call -----------------------------
+    # binaryOps.o: Program not runnable, 2 errors.
+    # ----------------------------- Captured stderr call -----------------------------
+    # ../../../../cosimulation/icarus/myhdl.vpi: Unable to find module file `../../../../cosimulation/icarus/myhdl.vpi' or `../../../../cosimulation/icarus/myhdl.vpi.vpi'.
+    # tb_binaryOps.v:24: Error: System task/function $from_myhdl() is not defined by any module.
+    # tb_binaryOps.v:29: Error: System task/function $to_myhdl() is not defined by any module.
+    "TestInc"
+    "TestInfer"
+    "testAugmOps"
+    "testBinaryOps"
+    "testUnaryOps"
+  ];
+
   passthru = {
     # If using myhdl as a dependency, use these if needed and not ghdl and
     # verlog from all-packages.nix
     inherit ghdl iverilog;
   };
-  checkPhase = ''
-    runHook preCheck
-
-    for target in {core,iverilog,ghdl}; do
-      env CI_TARGET="$target" bash ./scripts/ci.sh
-    done;
-
-    runHook postCheck
-  '';
 
   meta = {
     description = "Free, open-source package for using Python as a hardware description and verification language";
