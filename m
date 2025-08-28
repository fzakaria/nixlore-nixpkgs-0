From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/99] cudaPackages.tests.onnx-tensorrt: init
Date: Thu, 28 Aug 2025 00:23:55 +0000
Message-ID: <437723.patch.71228337e5da@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/71228337e5da42af00d5fda8f991a79ff9e46261
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../packages/tests/onnx-tensorrt/long.nix     | 40 +++++++++++++++++
 .../packages/tests/onnx-tensorrt/short.nix    | 43 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/long.nix
 create mode 100644 pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/short.nix

diff --git a/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/long.nix b/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/long.nix
new file mode 100644
index 000000000000..eb0fa74db933
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/long.nix
@@ -0,0 +1,40 @@
+{
+  cuda_cudart,
+  cudaNamePrefix,
+  onnx-tensorrt,
+  python3,
+  writeShellApplication,
+}:
+writeShellApplication {
+  derivationArgs = {
+    __structuredAttrs = true;
+    strictDeps = true;
+  };
+  name = "${cudaNamePrefix}-tests-onnx-tensorrt-long";
+  runtimeInputs = [
+    cuda_cudart
+    (python3.withPackages (ps: [
+      ps.onnx-tensorrt
+      ps.pytest
+      ps.six
+    ]))
+  ];
+  text = ''
+    args=(
+      python3
+      "${onnx-tensorrt.test_script}/onnx_backend_test.py"
+    )
+
+    if (( $# != 0 ))
+    then
+      args+=( "$@" )
+    else
+      args+=( --verbose )
+      echo "Running with default arguments: ''${args[*]}" >&2
+    fi
+
+    mkdir -p "$HOME/.onnx"
+    chmod -R +w "$HOME/.onnx"
+    "''${args[@]}"
+  '';
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/short.nix b/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/short.nix
new file mode 100644
index 000000000000..9415246f7c67
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/onnx-tensorrt/short.nix
@@ -0,0 +1,43 @@
+{
+  cuda_cudart,
+  cudaNamePrefix,
+  onnx-tensorrt,
+  python3,
+  writeShellApplication,
+}:
+writeShellApplication {
+  derivationArgs = {
+    __structuredAttrs = true;
+    strictDeps = true;
+  };
+  name = "${cudaNamePrefix}-tests-onnx-tensorrt-short";
+  runtimeInputs = [
+    cuda_cudart
+    (python3.withPackages (ps: [
+      ps.onnx-tensorrt
+      ps.pytest
+      ps.six
+    ]))
+  ];
+  text = ''
+    args=(
+      python3
+      "${onnx-tensorrt.test_script}/onnx_backend_test.py"
+    )
+
+    if (( $# != 0 ))
+    then
+      args+=( "$@" )
+    else
+      args+=(
+        --verbose
+        OnnxBackendRealModelTest
+      )
+      echo "Running with default arguments: ''${args[*]}" >&2
+    fi
+
+    mkdir -p "$HOME/.onnx"
+    chmod -R +w "$HOME/.onnx"
+    "''${args[@]}"
+  '';
+}
