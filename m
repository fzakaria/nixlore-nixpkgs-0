From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.exllamav3: init at 0.0.20
Date: Sat, 17 Jan 2026 19:07:17 +0000
Message-ID: <481121.patch.75b6cf208226@nixpkgs.nixlore.dev>
In-Reply-To: <481121@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121/commits/75b6cf20822621600b7db427d767acccf926d73a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exllamav3/default.nix      | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/exllamav3/default.nix

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
new file mode 100644
index 000000000000..51caa30ecf13
--- /dev/null
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  cudaPackages,
+  nix-update-script,
+
+  setuptools,
+
+  flash-attn,
+  formatron,
+  kbnf,
+  marisa-trie,
+  ninja,
+  numpy,
+  pillow,
+  pydantic,
+  pyyaml,
+  rich,
+  safetensors,
+  tokenizers,
+  torch,
+  typing-extensions,
+}:
+let
+  newerThanTuring = lib.filter (version: lib.versionOlder "7.9" version) torch.cudaCapabilities;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "exllamav3";
+  version = "0.0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "turboderp-org";
+    repo = "exllamav3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G3PtxKU/J4JEQQOwFmrSWuSr/hA4uyxRci3khXCwEqE=";
+  };
+
+  pythonRelaxDeps = [
+    "pydantic"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    ninja
+  ];
+
+  buildInputs = lib.optionals torch.cudaSupport [
+    cudaPackages.cuda_cudart # cuda_runtime.h
+    cudaPackages.libcusparse # cusparse.h
+    cudaPackages.libcublas # cublas_v2.h
+    cudaPackages.libcusolver # cusolverDn.h
+    cudaPackages.libcurand # curand_kernel.h
+  ];
+
+  dependencies = [
+    flash-attn
+    formatron
+    kbnf
+    marisa-trie
+    numpy
+    pillow
+    pydantic
+    pyyaml
+    rich
+    safetensors
+    tokenizers
+    torch
+    typing-extensions
+  ];
+
+  env = lib.optionalAttrs torch.cudaSupport {
+    CUDA_HOME = lib.getDev cudaPackages.cuda_nvcc;
+    # exllamav3 only supports turing or newer GPUs
+    # https://github.com/turboderp-org/exllamav3/issues/44
+    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" newerThanTuring;
+  };
+
+  pythonImportsCheck = [ "exllamav3" ];
+
+  # Tests require GPU hardware and external model files
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Quantization and inference library for running LLMs locally on modern consumer-class GPUs";
+    homepage = "https://github.com/turboderp-org/exllamav3";
+    changelog = "https://github.com/turboderp-org/exllamav3/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = [
+      "x86_64-windows"
+      "x86_64-linux"
+    ];
+    broken = !torch.cudaSupport; # Package requires CUDA for functionality
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c87988ef4d3..f17ebd606486 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5123,6 +5123,8 @@ self: super: with self; {
 
   exllamav2 = callPackage ../development/python-modules/exllamav2 { };
 
+  exllamav3 = callPackage ../development/python-modules/exllamav3 { };
+
   expandvars = callPackage ../development/python-modules/expandvars { };
 
   expects = callPackage ../development/python-modules/expects { };
