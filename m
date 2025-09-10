From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] python3Packages.comfy-kitchen: init at 0.2.7
Date: Wed, 10 Sep 2025 17:58:31 +0000
Message-ID: <441841.patch.74e72f6c5dfc@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/74e72f6c5dfc7838feaf20ea81d78af3b5fbbd52
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfy-kitchen/default.nix  | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfy-kitchen/default.nix

diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
new file mode 100644
index 000000000000..519c34a7aaef
--- /dev/null
+++ b/pkgs/development/python-modules/comfy-kitchen/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  torch,
+
+  nanobind,
+
+  unittestCheckHook,
+}:
+
+let
+  inherit (torch) cudaCapabilities cudaPackages; # cudaSupport
+  cudaSupport = false;
+in
+buildPythonPackage rec {
+  pname = "comfy-kitchen";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "comfy-kitchen";
+    tag = "v${version}";
+    hash = "sha256-v0xNWBn/FiRsPYe1ayVI8jRouhrEcITxMTJYJ773+/s=";
+  };
+  build-system = [
+    setuptools
+  ];
+
+  # TODO: make cuda stuff work
+  pypaBuildFlags = [
+    "--config-setting=--build-option=--no-cuda"
+  ];
+
+  preBuild = ''
+    substituteInPlace ./setup.py \
+      --replace-fail "BUILD_NO_CUDA = False" "BUILD_NO_CUDA = True"
+  '';
+
+  buildInputs = [] ++ lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      # # flash-attn build
+      # cuda_cudart # cuda_runtime_api.h
+      # libcusparse # cusparse.h
+      # cuda_cccl # nv/target
+      libcublas # cublas_v2.h
+      # libcusolver # cusolverDn.h
+      # libcurand # curand_kernel.h
+    ]
+  );
+
+  dependencies = [
+    nanobind
+    torch
+  ];
+
+  # optional-dependencies = {
+  #   cublas = [
+  #   ];
+  # };
+
+  pythonImportsCheck = [ "comfy_kitchen" ];
+
+  meta = {
+    description = "Fast kernel library for Diffusion inference with multiple compute backends";
+    homepage = "https://github.com/Comfy-Org/comfy-kitchen/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33b9668cdef7..f62bd4068cac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3122,6 +3122,8 @@ self: super: with self; {
 
   comfy-aimdo = callPackage ../development/python-modules/comfy-aimdo { };
 
+  comfy-kitchen = callPackage ../development/python-modules/comfy-kitchen { };
+
   comfyui-embedded-docs = callPackage ../development/python-modules/comfyui-embedded-docs { };
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
