From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compressed-tensors: skip tests failing with cudaSupport
Date: Wed, 09 Dec 2026 12:35:51 +0000
Message-ID: <599810.patch.ddde975c5576@nixpkgs.nixlore.dev>
In-Reply-To: <599810@nixpkgs.nixlore.dev>
References: <599810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599810/commits/ddde975c55768c4fbc195f5f9dd7b0c0b5dba3a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compressed-tensors/default.nix      | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index ab9ad3d0a387..9e1dbb5302cf 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -39,7 +39,9 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools_scm==8.2.0" "setuptools_scm"
+      --replace-fail \
+        "setuptools_scm==8.2.0" \
+        "setuptools_scm"
   '';
 
   build-system = [
@@ -146,6 +148,12 @@ buildPythonPackage (finalAttrs: {
     "tests/test_compressors/model_compressors/test_model_compressor_distributed.py"
     "tests/test_offload"
   ]
+  ++ lib.optionals torch.cudaSupport [
+    # Need a GPU
+    # RuntimeError: Found no NVIDIA driver on your system. Please check that you have an NVIDIA GPU
+    "tests/test_compressors/test_compress_decompress_module.py"
+    "tests/test_transform/factory/test_serialization.py"
+  ]
   ++ lib.optionals (!torch.cudaSupport) [
     # AssertionError: Torch not compiled with CUDA enabled
     "tests/test_compressors/test_compress_decompress_module.py"
