From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.exllamav2: drop
Date: Sun, 19 Jul 2026 18:05:23 +0000
Message-ID: <543569.patch.5507f97c7fa0@nixpkgs.nixlore.dev>
In-Reply-To: <543569@nixpkgs.nixlore.dev>
References: <543569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543569/commits/5507f97c7fa0b4d93e75d4831a3eab6666424163
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exllamav2/default.nix      | 108 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 110 deletions(-)
 delete mode 100644 pkgs/development/python-modules/exllamav2/default.nix

diff --git a/pkgs/development/python-modules/exllamav2/default.nix b/pkgs/development/python-modules/exllamav2/default.nix
deleted file mode 100644
index fd8304708569..000000000000
--- a/pkgs/development/python-modules/exllamav2/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-  torch,
-
-  cudaPackages,
-
-  # nativeBuildInputs
-  pybind11,
-
-  # dependencies
-  fastparquet,
-  flash-attn,
-  ninja,
-  numpy,
-  pandas,
-  pillow,
-  pygments,
-  regex,
-  rich,
-  safetensors,
-  tokenizers,
-  websockets,
-}:
-buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
-  pname = "exllamav2";
-  version = "0.3.2";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "turboderp-org";
-    repo = "exllamav2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WbpbANenOuy6F0qAKVKAmolHjgRKfPxSVud8FZG1TXw=";
-  };
-
-  build-system = [
-    setuptools
-    torch
-  ];
-
-  nativeBuildInputs = [
-    ninja
-  ];
-
-  preConfigure = ''
-    export MAX_JOBS="$NIX_BUILD_CORES"
-    export NVCC_THREADS=2
-  '';
-
-  buildInputs = [
-    pybind11
-  ]
-  ++ lib.optionals torch.cudaSupport [
-    cudaPackages.cuda_cudart # cuda_runtime.h
-    cudaPackages.libcublas # cublas_v2.h
-    cudaPackages.libcurand # curand_kernel.h
-    cudaPackages.libcusolver # cusolverDn.h
-    cudaPackages.libcusparse # cusparse.h
-  ];
-
-  env = lib.optionalAttrs torch.cudaSupport {
-    CUDA_HOME = lib.getDev cudaPackages.cuda_nvcc;
-    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
-  };
-
-  dependencies = [
-    fastparquet
-    flash-attn
-    ninja
-    numpy
-    pandas
-    pillow
-    pygments
-    regex
-    rich
-    safetensors
-    tokenizers
-    torch
-    websockets
-  ];
-
-  pythonImportsCheck = [ "exllamav2" ];
-
-  # Tests require GPU hardware and external model files
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/turboderp-org/exllamav2";
-    description = "Inference library for running LLMs locally on modern consumer-class GPUs";
-    changelog = "https://github.com/turboderp-org/exllamav2/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    platforms = [
-      "x86_64-windows"
-      "x86_64-linux"
-    ];
-
-    # Package requires CUDA or ROCm for functionality
-    # ROCm support is partially implemented but untested
-    broken = !torch.cudaSupport;
-    maintainers = with lib.maintainers; [ BatteredBunny ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 062af50d1470..fd1601785079 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -219,6 +219,7 @@ mapAliases {
   esig = throw "'esig' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-27
   et_xmlfile = throw "'et_xmlfile' has been renamed to/replaced by 'et-xmlfile'"; # Converted to throw 2025-10-29
   ev3dev2 = throw "'ev3dev2' has been renamed to/replaced by 'python-ev3dev2'"; # Converted to throw 2025-10-29
+  exllamav2 = throw "'exllamav2' was removed because it is archived upstream and support was dropped in tabbyapi"; # Added 2026-07-19
   eyeD3 = throw "'eyeD3' has been renamed to/replaced by 'eyed3'"; # Converted to throw 2025-10-29
   f3d_egl = lib.warnOnInstantiate "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # added 2025-07-18
   Fabric = throw "'Fabric' has been renamed to/replaced by 'fabric'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ccdc7774bb4..f5f981ffcbe7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5662,8 +5662,6 @@ self: super: with self; {
 
   exiv2 = callPackage ../development/python-modules/exiv2 { inherit (pkgs) exiv2; };
 
-  exllamav2 = callPackage ../development/python-modules/exllamav2 { };
-
   exllamav3 = callPackage ../development/python-modules/exllamav3 { };
 
   expandvars = callPackage ../development/python-modules/expandvars { };
