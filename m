From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.onnx-ir: fix failing tests
Date: Mon, 16 Nov 2026 16:58:28 +0000
Message-ID: <589094.patch.da0c61c8d67b@nixpkgs.nixlore.dev>
In-Reply-To: <589094@nixpkgs.nixlore.dev>
References: <589094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589094/commits/da0c61c8d67bf4edb9a180cadea92870a07d4ab4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx-ir/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/onnx-ir/default.nix b/pkgs/development/python-modules/onnx-ir/default.nix
index a7f50855771d..70e5b10356ff 100644
--- a/pkgs/development/python-modules/onnx-ir/default.nix
+++ b/pkgs/development/python-modules/onnx-ir/default.nix
@@ -71,6 +71,11 @@ buildPythonPackage (finalAttrs: {
 
     # Circular dependency with onnxscript
     "test_correct_module_name"
+
+    # AssertionError: BufferError not raised
+    # ml-dtypes>=0.7.0 registers its types with NumPy's DLPack support
+    "test_tensor_proto_tensor_bfloat16"
+    "test_tensor_proto_tensor_float8"
   ];
 
   disabledTestPaths = [
