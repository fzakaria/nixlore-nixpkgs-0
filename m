From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: make cpp_extension work without a compiler or ninja in PATH
Date: Thu, 05 Nov 2026 11:26:06 +0000
Message-ID: <583580.patch.8a32c00d0f36@nixpkgs.nixlore.dev>
In-Reply-To: <583580@nixpkgs.nixlore.dev>
References: <583580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583580/commits/8a32c00d0f367fdfc7b9d2d619247fd84e4c20c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch.utils.cpp_extension now defaults to the Nix C++ compiler and ninja,
and adds pybind11's headers (vendored in upstream wheels) to its include paths.
Add a test building an extension with load_inline from a plain python env.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torch/source/default.nix   | 58 ++++++++++++++++---
 .../torch/tests/cpp-extension.nix             | 35 +++++++++++
 .../python-modules/torch/tests/default.nix    |  2 +
 3 files changed, 86 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/torch/tests/cpp-extension.nix

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 7580af045362..f8cc583252ee 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -126,6 +126,10 @@ let
 
   setBool = v: if v then "1" else "0";
 
+  # Compiler and build tool used at runtime by torch.compile and torch.utils.cpp_extension
+  cxx = lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++";
+  ninjaExe = lib.getExe targetPackages.ninja;
+
   # https://github.com/pytorch/pytorch/blob/v2.11.0/torch/utils/cpp_extension.py#L2569-L2572
   supportedTorchCudaCapabilities =
     let
@@ -355,7 +359,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
     ''
       substituteInPlace torch/_inductor/codecache.py \
-        --replace-fail '"openssl"' '"${lib.getExe openssl}"'
+        --replace-fail \
+          '"openssl"' \
+          '"${lib.getExe openssl}"'
     ''
     + ''
       substituteInPlace cmake/public/cuda.cmake \
@@ -366,13 +372,17 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
           "set(CUDAToolkit_ROOT" \
           "# Upstream: set(CUDAToolkit_ROOT"
       substituteInPlace third_party/gloo/cmake/Cuda.cmake \
-        --replace-warn "find_package(CUDAToolkit 7.0" "find_package(CUDAToolkit"
+        --replace-warn \
+          "find_package(CUDAToolkit 7.0" \
+          "find_package(CUDAToolkit"
     ''
     # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
     + ''
       sed -i -e "/from __future__ import/d" **.py
       substituteInPlace third_party/NNPACK/CMakeLists.txt \
-        --replace-fail "PYTHONPATH=" 'PYTHONPATH=$ENV{PYTHONPATH}:'
+        --replace-fail \
+          "PYTHONPATH=" \
+          'PYTHONPATH=$ENV{PYTHONPATH}:'
     ''
     # flag from cmakeFlags doesn't work, not clear why
     # setting it at the top of NNPACK's own CMakeLists does
@@ -389,25 +399,55 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Ensure that torch profiler unwind uses addr2line from nix
     + ''
       substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
-        --replace-fail 'addr2line_binary_ = "addr2line"' 'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
+        --replace-fail \
+          'addr2line_binary_ = "addr2line"' \
+          'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
     ''
     # Ensures torch compile can find and use compilers from nix.
     + ''
       substituteInPlace torch/_inductor/config.py \
-        --replace-fail '"clang++" if sys.platform == "darwin" else "g++"' \
-        '"${lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++"}"'
+        --replace-fail \
+          '"clang++" if sys.platform == "darwin" else "g++"' \
+          '"${cxx}"'
+    ''
+    # cpp_extension: find the compiler and ninja without relying on PATH.
+    # Also add pybind11's headers, which upstream wheels vendor under torch/include.
+    + ''
+      substituteInPlace torch/utils/cpp_extension.py \
+        --replace-fail \
+          "compiler = os.environ.get('CXX', 'c++')" \
+          "compiler = os.environ.get('CXX', '${cxx}')" \
+        --replace-fail \
+          "['ninja', '--version']" \
+          "['${ninjaExe}', '--version']" \
+        --replace-fail \
+          "['ninja', '-v']" \
+          "['${ninjaExe}', '-v']" \
+        --replace-fail \
+          "os.path.join(lib_include, 'torch', 'csrc', 'api', 'include')," \
+          "os.path.join(lib_include, 'torch', 'csrc', 'api', 'include'), '${lib.getInclude pybind11}/include'," \
+        --replace-fail \
+          '"-I {}".format(sysconfig.get_path("include")),' \
+          '"-I {}".format(sysconfig.get_path("include")), "-I ${lib.getInclude pybind11}/include",'
     ''
     # Doesn't pick up the environment variable?
     + lib.optionalString rocmSupport ''
       substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
-        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
+        --replace-fail \
+          "\''$ENV{ROCM_SOURCE_DIR}" \
+          "${rocmtoolkit_joined}"
+
       patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
     ''
     # When possible, composable kernel as dependency, rather than built-in third-party
     + lib.optionalString (rocmSupport && !vendorComposableKernel) ''
       substituteInPlace aten/src/ATen/CMakeLists.txt \
-        --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" "" \
-        --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" ""
+        --replace-fail \
+          "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" \
+          "" \
+        --replace-fail \
+          "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" \
+          ""
     ''
     # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
     # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
diff --git a/pkgs/development/python-modules/torch/tests/cpp-extension.nix b/pkgs/development/python-modules/torch/tests/cpp-extension.nix
new file mode 100644
index 000000000000..0a8e82bd126a
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/cpp-extension.nix
@@ -0,0 +1,35 @@
+{
+  runCommandWith,
+  stdenvNoCC,
+  python,
+  writableTmpDirAsHomeHook,
+}:
+let
+  pythonEnv = python.withPackages (ps: [ ps.torch ]);
+in
+# No compiler or ninja in the environment: torch.utils.cpp_extension must find them on its own
+runCommandWith
+  {
+    name = "torch-cpp-extension-check";
+    stdenv = stdenvNoCC;
+    derivationArgs.nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+  }
+  ''
+    unset CC CXX
+    export TORCH_EXTENSIONS_DIR="$TMPDIR/torch_extensions"
+
+    ${pythonEnv.interpreter} - <<'EOF'
+    import torch
+    from torch.utils.cpp_extension import load_inline
+
+    ext = load_inline(
+        name="add_one",
+        cpp_sources="torch::Tensor add_one(torch::Tensor x) { return x + 1; }",
+        functions=["add_one"],
+        verbose=True,
+    )
+    assert torch.equal(ext.add_one(torch.zeros(3)), torch.ones(3))
+    EOF
+
+    touch $out
+  ''
diff --git a/pkgs/development/python-modules/torch/tests/default.nix b/pkgs/development/python-modules/torch/tests/default.nix
index 28e6081b792a..0ece3b7e31eb 100644
--- a/pkgs/development/python-modules/torch/tests/default.nix
+++ b/pkgs/development/python-modules/torch/tests/default.nix
@@ -49,6 +49,8 @@ in
   inherit tester-compileCpu;
   compileCpu = tester-compileCpu.gpuCheck;
 
+  cpp-extension = callPackage ./cpp-extension.nix { };
+
   mnist-example = callPackage ./mnist-example { };
 
   # Core packages from the torch ecosystem
