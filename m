From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-nn: 0.4.0 -> 0.4.1
Date: Wed, 21 Oct 2026 09:29:26 +0000
Message-ID: <576753.patch.ea7c8f606303@nixpkgs.nixlore.dev>
In-Reply-To: <576753@nixpkgs.nixlore.dev>
References: <576753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576753/commits/ea7c8f606303d71268752df6791b4c21e9f81aaa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/warp-nn/compare/v0.4.0...v0.4.1

Changelog: https://github.com/NVIDIA/warp-nn/blob/v0.4.1/CHANGELOG.md
---
 .../python-modules/warp-nn/default.nix        | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/warp-nn/default.nix b/pkgs/development/python-modules/warp-nn/default.nix
index fb41f0c47adf..55a3a7f65c7b 100644
--- a/pkgs/development/python-modules/warp-nn/default.nix
+++ b/pkgs/development/python-modules/warp-nn/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -18,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "warp-nn";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "NVIDIA";
     repo = "warp-nn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RmYibOwEFIAN3VWpWL1ZQr14ZJGxvBopvhp1JrheU18=";
+    hash = "sha256-6wFjPbIQKVupoZu5udMNelUnmQ2VeYykeDiWjoZTBjM=";
   };
 
   build-system = [
@@ -49,6 +50,23 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # AssertionError: Arrays are not equal
     "test_boundary_gradients"
+
+    # AssertionError: assert False
+    # 'AMD Ryzen Threadripper 9970X 32-Cores, 64 logical cores'.startswith('CPU')
+    "test_describe_device"
+
+    # AssertionError: Not equal to tolerance rtol=0.005, atol=1e-06
+    "test_extreme_values[cpu-float16-none]"
+
+    # Requires a git repository
+    "test_main_baseline_twice"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Wrong results on CPUs with SVE (Cortex-A720, Cortex-X925), fine on Neoverse N1
+    # AssertionError: [all-close] Failed (at index 0)
+    "tests/modules/layers/test_conv_1d.py::test_forward"
+    "tests/modules/layers/test_conv_2d.py::test_forward"
   ];
 
   meta = {
