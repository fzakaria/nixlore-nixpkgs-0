From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: init at 4.0.0.beta15
Date: Mon, 01 Jun 2026 03:13:03 +0000
Message-ID: <526592.patch.ac2c04dbc563@nixpkgs.nixlore.dev>
In-Reply-To: <526592@nixpkgs.nixlore.dev>
References: <526592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526592/commits/ac2c04dbc56389c8751478f2fb77c8b831307773
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-attn/4.nix           | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/flash-attn/4.nix

diff --git a/pkgs/development/python-modules/flash-attn/4.nix b/pkgs/development/python-modules/flash-attn/4.nix
new file mode 100644
index 000000000000..c18b20a1226c
--- /dev/null
+++ b/pkgs/development/python-modules/flash-attn/4.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  apache-tvm-ffi,
+  cuda-bindings,
+  einops,
+  nvidia-cutlass-dsl,
+  quack-kernels,
+  torch,
+  torch-c-dlpack-ext,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "flash-attention-4";
+  version = "4.0.0.beta15";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Dao-AILab";
+    repo = "flash-attention";
+    tag = "fa4-v${finalAttrs.version}";
+    hash = "sha256-k6158mEJocKIRS4MQIM+Ih4VMHnXCKJGcykZFi91J2w=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/flash_attn/cute";
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    # Used in flash_attn/cute/interface.py
+    cuda-bindings
+
+    apache-tvm-ffi
+    einops
+    nvidia-cutlass-dsl
+    quack-kernels
+    torch
+    torch-c-dlpack-ext
+  ];
+
+  pythonImportsCheck = [ "flash_attn.cute" ];
+
+  # no tests
+  doCheck = false;
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  meta = {
+    description = "Official implementation of FlashAttention and FlashAttention-2";
+    homepage = "https://github.com/Dao-AILab/flash-attention";
+    changelog = "https://github.com/Dao-AILab/flash-attention/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fec3053e53d8..beaad3a2d7bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5703,6 +5703,8 @@ self: super: with self; {
 
   flash-attn = callPackage ../development/python-modules/flash-attn { };
 
+  flash-attn-4 = callPackage ../development/python-modules/flash-attn/4.nix { };
+
   flash-mla = callPackage ../development/python-modules/flash-mla { };
 
   flashinfer = callPackage ../development/python-modules/flashinfer { };
