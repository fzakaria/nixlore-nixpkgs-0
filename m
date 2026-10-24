From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vllm: cosmetic cleanup
Date: Sat, 24 Oct 2026 16:46:34 +0000
Message-ID: <578379.patch.ec7e6d0770cb@nixpkgs.nixlore.dev>
In-Reply-To: <578379@nixpkgs.nixlore.dev>
References: <578379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578379/commits/ec7e6d0770cb3e470371a1cec47da82d81299380
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vllm/default.nix           | 104 +++++++++---------
 1 file changed, 53 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 6bc6c1b0eb02..2e9ec0b6e053 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -426,61 +426,36 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     ./0006-drop-rocm-extra-reqs.patch
   ];
 
-  postPatch = ''
+  postPatch =
     # Remove vendored pynvml entirely
-    rm vllm/third_party/pynvml.py
-    substituteInPlace tests/utils.py \
-      --replace-fail \
-        "from vllm.third_party.pynvml import" \
-        "from pynvml import"
-    substituteInPlace vllm/utils/import_utils.py \
-      --replace-fail \
-        "import vllm.third_party.pynvml as pynvml" \
-        "import pynvml"
-
+    ''
+      rm vllm/third_party/pynvml.py
+      substituteInPlace tests/utils.py \
+        --replace-fail \
+          "from vllm.third_party.pynvml import" \
+          "from pynvml import"
+      substituteInPlace vllm/utils/import_utils.py \
+        --replace-fail \
+          "import vllm.third_party.pynvml as pynvml" \
+          "import pynvml"
+    ''
     # pythonRelaxDeps does not cover build-system
-    substituteInPlace pyproject.toml \
-      --replace-fail "torch ==" "torch >=" \
-      --replace-fail "setuptools>=77.0.3,<81.0.0" "setuptools"
-
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "torch ==" "torch >=" \
+        --replace-fail "setuptools>=77.0.3,<81.0.0" "setuptools"
+    ''
     # Ignore the python version check because it hard-codes minor versions and
     # lags behind `ray`'s python interpreter support
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        'set(PYTHON_SUPPORTED_VERSIONS' \
-        'set(PYTHON_SUPPORTED_VERSIONS "${lib.versions.majorMinor python.version}"'
-
-    substituteInPlace tools/build_rust.py \
-      --replace-fail 'features=["native-tls-vendored"],' ""
-  '';
-
-  # fastapi and many other packages are pinned strictly in vllm
-  pythonRelaxDeps = true;
-
-  pythonRemoveDeps = [
-    # Not packaged in nixpkgs.
-    "flashinfer-cubin"
-    "nvidia-cudnn-frontend"
-    "apache-tvm-ffi" # vllm does not depend on it directly, its version is only pinned for compatibility with tilelang (also removed).
-    "tilelang"
-    "fastsafetensors"
-    "instanttensor"
-
-    # QuACK and Cutlass DSL seem to be added only for FA4
-    # which in our case handles its own deps
-    "nvidia-cutlass-dsl"
-    "quack-kernels"
-
-    # Optional Humming kernels for quantization
-    "humming-kernels"
-
-    # Not packaged in nixpkgs. Fork of openai-harmony (which we use instead) providing the same
-    # `openai_harmony` module, but with embedded tiktoken vocabularies.
-    "oss-harmony"
-
-    # ROCm-only, not packaged in nixpkgs
-    "mooncake-transfer-engine-rocm"
-  ];
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'set(PYTHON_SUPPORTED_VERSIONS' \
+          'set(PYTHON_SUPPORTED_VERSIONS "${lib.versions.majorMinor python.version}"'
+
+      substituteInPlace tools/build_rust.py \
+        --replace-fail 'features=["native-tls-vendored"],' ""
+    '';
 
   nativeBuildInputs = [
     which
@@ -560,6 +535,33 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     llvmPackages.openmp
   ];
 
+  # fastapi and many other packages are pinned strictly in vllm
+  pythonRelaxDeps = true;
+
+  pythonRemoveDeps = [
+    # Not packaged in nixpkgs.
+    "flashinfer-cubin"
+    "nvidia-cudnn-frontend"
+    "apache-tvm-ffi" # vllm does not depend on it directly, its version is only pinned for compatibility with tilelang (also removed).
+    "tilelang"
+    "fastsafetensors"
+    "instanttensor"
+
+    # QuACK and Cutlass DSL seem to be added only for FA4
+    # which in our case handles its own deps
+    "nvidia-cutlass-dsl"
+    "quack-kernels"
+
+    # Optional Humming kernels for quantization
+    "humming-kernels"
+
+    # Not packaged in nixpkgs. Fork of openai-harmony (which we use instead) providing the same
+    # `openai_harmony` module, but with embedded tiktoken vocabularies.
+    "oss-harmony"
+
+    # ROCm-only, not packaged in nixpkgs
+    "mooncake-transfer-engine-rocm"
+  ];
   dependencies = [
     aioprometheus
     anthropic
