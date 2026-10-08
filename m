From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxscript: disable test broken by onnx 1.23
Date: Thu, 08 Oct 2026 19:45:40 +0000
Message-ID: <571841.patch.e05b2b73d690@nixpkgs.nixlore.dev>
In-Reply-To: <571841@nixpkgs.nixlore.dev>
References: <571841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571841/commits/e05b2b73d690b1da91cb8b04d24a35024ef16b10
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onnx 1.23 added a mode attribute to SpaceToDepth along with the
test_spacetodepth_crd_mode_example backend test case.
test_onnxfns_space_to_depth checks onnxscript's SpaceToDepth test
function, which only implements the DCR mode, against every SpaceToDepth
test case shipped by onnx, so it now fails on the CRD case.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/onnxscript/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/onnxscript/default.nix b/pkgs/development/python-modules/onnxscript/default.nix
index b668e25244e6..4f5c4584acfd 100644
--- a/pkgs/development/python-modules/onnxscript/default.nix
+++ b/pkgs/development/python-modules/onnxscript/default.nix
@@ -91,6 +91,11 @@ buildPythonPackage (finalAttrs: {
     # onnxruntime.capi.onnxruntime_pybind11_state.NotImplemented: [ONNXRuntimeError] : 9 :
     # NOT_IMPLEMENTED : Could not find an implementation for SplitToSequence(11) node with name '_inlfunc_aten_split_with_sizes_n0'
     "test_output_match_opinfo__split_with_sizes_cpu_bool"
+
+    # AssertionError: Not equal to tolerance rtol=1e-05, atol=0
+    # The SpaceToDepth test function only implements the DCR mode, but is checked against every SpaceToDepth test case
+    # shipped by onnx, which include test_spacetodepth_crd_mode_example since onnx 1.23.
+    "test_onnxfns_space_to_depth"
   ];
 
   disabledTestPaths = [
