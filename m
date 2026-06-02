From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 11:11:29 +0000
Message-ID: <527095.patch.a8e8c1d3bd43@nixpkgs.nixlore.dev>
In-Reply-To: <527095@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095/commits/a8e8c1d3bd430634ed28c71242226cc4762007a7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../torch-memory-saver/default.nix            | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-memory-saver/default.nix

diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
new file mode 100644
index 000000000000..cba5fd9c72c1
--- /dev/null
+++ b/pkgs/development/python-modules/torch-memory-saver/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+  symlinkJoin,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
+  autoAddDriverRunpath,
+
+  # dependencies
+  torch,
+
+  # tests
+  nvidia-ml-py,
+  pytestCheckHook,
+  torch-memory-saver,
+}:
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
+  pname = "torch-memory-saver";
+  version = "0.0.9.post1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fzyzcjy";
+    repo = "torch_memory_saver";
+    # branch 0.0.9.post1
+    rev = "0c88c358824bd304daeec34ac792a55e3fa2c1f2";
+    hash = "sha256-xYkHhfCj3cOzAK5pmWCDfRw5FL8BzBkeUaDnqVlmSiY=";
+  };
+
+  # fix CUDA library_dirs
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail lib64 lib
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+  ];
+
+  env = {
+    TMS_CUDA_MAJOR = cudaPackages.cudaMajorVersion;
+    CUDA_HOME = symlinkJoin {
+      name = "cudatoolkit-joined";
+      paths = [
+        cudaPackages.cuda_nvcc # crt/host_defines.h
+        cudaPackages.cuda_cudart # cuda_runtime_api.h
+      ];
+    };
+  };
+
+  dependencies = [
+    nvidia-ml-py
+    torch
+  ];
+
+  pythonImportsCheck = [ "torch_memory_saver" ];
+
+  preCheck = ''
+    rm -r torch_memory_saver
+  '';
+
+  # requires GPU
+  doCheck = false;
+  nativeCheckInputs = [
+    # propagated from torch
+    nvidia-ml-py
+    pytestCheckHook
+  ];
+
+  passthru.gpuCheck = torch-memory-saver.overridePythonAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    doCheck = true;
+  };
+
+  meta = {
+    description = "Library that allows tensor memory to be temporarily released and resumed later";
+    homepage = "https://github.com/fzyzcjy/torch_memory_saver";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prince213 ];
+    # TODO: ROCm
+    broken = !torch.cudaSupport;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4ff36be4137..bfc5d1637369 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19820,6 +19820,8 @@ self: super: with self; {
 
   torch-geometric = callPackage ../development/python-modules/torch-geometric { };
 
+  torch-memory-saver = callPackage ../development/python-modules/torch-memory-saver { };
+
   # Required to test triton
   torch-no-triton = self.torch.override { tritonSupport = false; };
 
