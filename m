From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchao: disable failing test on darwin (unknown FP type)
Date: Sun, 14 Jun 2026 20:43:13 +0000
Message-ID: <531783.patch.48e6d9662e37@nixpkgs.nixlore.dev>
In-Reply-To: <531783@nixpkgs.nixlore.dev>
References: <531783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531783/commits/48e6d9662e373c29ea961b8978306cb1d55a1e5c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchao/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 3edd4c19fe7e..ae20677483af 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -325,6 +325,7 @@ buildPythonPackage (finalAttrs: {
 
     # TypeError: Trying to convert Float8_e4m3fn to the MPS backend but it does not have support for that dtype.
     "test/quantization/quantize_/workflows/float8/test_float8_tensor.py"
+    "test/test_low_bit_optim.py::TestOptim::test_subclass_appearance_dtype_subclass2_device_mps"
 
     # AssertionError: Torch not compiled with CUDA enabled
     "test/integration/test_integration.py"
