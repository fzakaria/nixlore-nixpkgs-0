From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.exllamav2: init at 0.3.2
Date: Sat, 17 Jan 2026 19:07:16 +0000
Message-ID: <481121.patch.ffb1019f79c2@nixpkgs.nixlore.dev>
In-Reply-To: <481121@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121/commits/ffb1019f79c22e4020816db6555487225d5a8673
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exllamav2/default.nix      | 107 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/python-modules/exllamav2/default.nix

diff --git a/pkgs/development/python-modules/exllamav2/default.nix b/pkgs/development/python-modules/exllamav2/default.nix
new file mode 100644
index 000000000000..9c14dfb1cbaf
--- /dev/null
+++ b/pkgs/development/python-modules/exllamav2/default.nix
@@ -0,0 +1,107 @@
+{
+  fetchFromGitHub,
+  lib,
+  cudaPackages,
+  buildPythonPackage,
+  nix-update-script,
+
+  setuptools,
+
+  pybind11,
+
+  which,
+
+  fastparquet,
+  flash-attn,
+  ninja,
+  numpy,
+  pandas,
+  pillow,
+  pygments,
+  regex,
+  rich,
+  safetensors,
+  tokenizers,
+  torch,
+  websockets,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "exllamav2";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "turboderp-org";
+    repo = "exllamav2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WbpbANenOuy6F0qAKVKAmolHjgRKfPxSVud8FZG1TXw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    pybind11
+  ]
+  ++ lib.optionals torch.cudaSupport [
+    cudaPackages.libcusparse # cusparse.h
+    cudaPackages.libcublas # cublas_v2.h
+    cudaPackages.libcusolver # cusolverDn.h
+    cudaPackages.libcurand # curand_kernel.h
+    cudaPackages.cuda_cudart # cuda_runtime.h
+  ];
+
+  env = lib.optionalAttrs torch.cudaSupport {
+    CUDA_HOME = lib.getDev cudaPackages.cuda_nvcc;
+    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+  };
+
+  nativeBuildInputs = [
+    ninja
+    which
+  ];
+
+  pythonRelaxDeps = [
+    "numpy" # Wants numpy 1.26.4
+  ];
+
+  dependencies = [
+    fastparquet
+    flash-attn
+    ninja
+    numpy
+    pandas
+    pillow
+    pygments
+    regex
+    rich
+    safetensors
+    tokenizers
+    torch
+    websockets
+  ];
+
+  pythonImportsCheck = [ "exllamav2" ];
+
+  # Tests require GPU hardware and external model files
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/turboderp-org/exllamav2";
+    description = "Inference library for running LLMs locally on modern consumer-class GPUs";
+    changelog = "https://github.com/turboderp-org/exllamav2/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-windows"
+      "x86_64-linux"
+    ];
+
+    # Package requires CUDA or ROCm for functionality
+    # ROCm support is partially implemented but untested
+    broken = !torch.cudaSupport;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb96a9c85bfc..1c87988ef4d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5121,6 +5121,8 @@ self: super: with self; {
 
   exiv2 = callPackage ../development/python-modules/exiv2 { inherit (pkgs) exiv2; };
 
+  exllamav2 = callPackage ../development/python-modules/exllamav2 { };
+
   expandvars = callPackage ../development/python-modules/expandvars { };
 
   expects = callPackage ../development/python-modules/expects { };
