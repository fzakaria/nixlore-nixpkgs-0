From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepspeed: init at 0.19.2
Date: Tue, 14 Jul 2026 14:16:30 +0000
Message-ID: <541806.patch.4ce6722eec0b@nixpkgs.nixlore.dev>
In-Reply-To: <541806@nixpkgs.nixlore.dev>
References: <541806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541806/commits/4ce6722eec0b5a040a850a370e36904db1807b59
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepspeed/default.nix      | 118 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/development/python-modules/deepspeed/default.nix

diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
new file mode 100644
index 000000000000..33a7836d4ff4
--- /dev/null
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  einops,
+  hjson,
+  msgpack,
+  ninja,
+  numpy,
+  cupy,
+  cutlass,
+  packaging,
+  psutil,
+  py-cpuinfo,
+  pydantic,
+  torch,
+  tqdm,
+  nix-update-script,
+  cudaPackages,
+  symlinkJoin,
+}:
+
+let
+  cudaVersion = cudaPackages.cudaMajorMinorVersion;
+
+  inherit (torch) cudaCapabilities cudaSupport;
+
+  cuda-native-redist = symlinkJoin {
+    name = "cuda-native-redist-${cudaVersion}";
+    paths = with cudaPackages; [
+      (lib.getDev cuda_cudart)
+      (lib.getLib cuda_cudart)
+      (lib.getStatic cuda_cudart)
+      cuda_nvcc
+    ];
+  };
+
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "deepspeed";
+  version = "0.19.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "deepspeedai";
+    repo = "DeepSpeed";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nw1rw65hdqhARFR7W+XmmRT/pLkCi5nTF+6R9L3bLyo=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    einops
+    hjson
+    msgpack
+    ninja
+    numpy
+    packaging
+    psutil
+    py-cpuinfo
+    pydantic
+    setuptools
+    torch
+    tqdm
+  ]
+  ++ lib.optionals cudaSupport [
+    cutlass
+    cupy
+  ];
+
+  postPatch = ''
+    substituteInPlace deepspeed/ops/op_builder/builder.py \
+      --replace-fail 'import distutils' 'import setuptools._distutils'
+  ''
+  + lib.optionalString cudaSupport ''
+    # Hardcode CUDA_HOME to nix store path for JIT op compilation at runtime
+    substituteInPlace deepspeed/ops/op_builder/builder.py \
+      --replace-fail \
+        "cuda_home = torch.utils.cpp_extension.CUDA_HOME" \
+        "cuda_home = '${cuda-native-redist}'"
+
+    # Hardcode CUTLASS_PATH to nix store path
+    substituteInPlace deepspeed/ops/op_builder/evoformer_attn.py \
+      --replace-fail \
+        "self.cutlass_path = os.environ.get(\"CUTLASS_PATH\")" \
+        "self.cutlass_path = '${cutlass}'"
+  '';
+
+  env = lib.optionalAttrs cudaSupport {
+    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" cudaCapabilities;
+  };
+
+  preConfigure = ''
+    # setuptools writes to ~/.cache during builds
+    export HOME=$TMPDIR
+  '';
+
+  pythonImportsCheck = [
+    "deepspeed"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Deep learning optimization library that makes distributed training and inference easy, efficient, and effective.";
+    homepage = "https://www.deepspeed.ai/";
+    changelog = "https://github.com/deepspeedai/DeepSpeed/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ccb3285fe6d..7e161dfe0395 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4177,6 +4177,8 @@ self: super: with self; {
 
   deepsearch-toolkit = callPackage ../development/python-modules/deepsearch-toolkit { };
 
+  deepspeed = callPackage ../development/python-modules/deepspeed { };
+
   deeptoolsintervals = callPackage ../development/python-modules/deeptoolsintervals { };
 
   deepwave = callPackage ../development/python-modules/deepwave { };
