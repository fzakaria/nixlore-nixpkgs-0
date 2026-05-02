From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] python3Packages.comfy-kitchen: init at 0.2.22
Date: Sat, 02 May 2026 04:52:59 +0000
Message-ID: <515744.patch.60501c2470b5@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/60501c2470b546cfaa96e1f83fcd73d699b4008e
X-GitHub-Login: caniko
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
index 000000000000..6b89656a2819
--- /dev/null
+++ b/pkgs/development/python-modules/comfy-kitchen/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  config,
+  cudaSupport ? config.cudaSupport,
+  fetchFromGitHub,
+  nanobind,
+  setuptools,
+  torch,
+  comfyui,
+}:
+
+let
+  inherit (torch) cudaPackages;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "comfy-kitchen";
+  version = "0.2.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "comfy-kitchen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3neQWBLlB0bFQYbbkIy78eaBBwWQEdpUtDFIt0EIzb0=";
+  };
+
+  nativeBuildInputs = lib.optionals cudaSupport [
+    cmake
+  ];
+
+  buildInputs = lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cuda_cudart
+      libcublas
+    ]
+  );
+
+  build-system = [
+    nanobind
+    setuptools
+  ];
+
+  dependencies = [ torch ];
+
+  dontUseCmakeConfigure = true;
+
+  pypaBuildFlags =
+    if cudaSupport then
+      [
+        ''--config-setting=--cuda-archs="${
+          lib.concatMapStringsSep ";" cudaPackages.flags.dropDots torch.cudaCapabilities
+        }"''
+      ]
+    else
+      [ "-C--global-option=--no-cuda" ];
+
+  env = lib.optionalAttrs cudaSupport {
+    CUDA_HOME = cudaPackages.cuda_nvcc;
+  };
+
+  # Upstream tests exercise the CUDA/Triton kernel backends; this build
+  # might use BUILD_NO_CUDA = True, so those backends would be unavailable
+  # and additionally the nix sandbox would prevent it.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfy_kitchen" ];
+
+  meta = {
+    description = "Fast kernel library for ComfyUI with multiple compute backends";
+    homepage = "https://github.com/Comfy-Org/comfy-kitchen";
+    license = lib.licenses.asl20;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 257ebd4dfe73..67a1e9802df9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3461,6 +3461,8 @@ self: super: with self; {
 
   comfy-angle = callPackage ../development/python-modules/comfy-angle { };
 
+  comfy-kitchen = callPackage ../development/python-modules/comfy-kitchen { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
