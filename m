From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.quack-kernels: init at 0.5.0
Date: Thu, 28 May 2026 08:39:33 +0000
Message-ID: <525141.patch.5e7437d691a4@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/5e7437d691a416992318c98739a628347ee8bc17
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quack-kernels/default.nix  | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/quack-kernels/default.nix

diff --git a/pkgs/development/python-modules/quack-kernels/default.nix b/pkgs/development/python-modules/quack-kernels/default.nix
new file mode 100644
index 000000000000..cabd08370b5c
--- /dev/null
+++ b/pkgs/development/python-modules/quack-kernels/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  apache-tvm-ffi,
+  einops,
+  nvidia-cutlass-dsl,
+  # nvidia-matmul-heuristics,
+  jax,
+  # jax-tvm-ffi,
+  pandas,
+  setuptools,
+  torch,
+  torch-c-dlpack-ext,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "quack-kernels";
+  version = "0.5.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Dao-AILab";
+    repo = "quack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y56jJUTn/HopOe0yNxxxwMf+abXSdzTa8+YoiHd/rFE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    apache-tvm-ffi
+    einops
+    nvidia-cutlass-dsl
+    torch
+    torch-c-dlpack-ext
+  ];
+
+  optional-dependencies = {
+    heuristics = [
+      # nvidia-matmul-heuristics
+    ];
+    jax = [
+      jax
+      # jax-tvm-ffi
+    ];
+    bench = [
+      pandas
+    ];
+  };
+
+  pythonImportsCheck = [
+    "quack"
+  ];
+
+  # Fatal Python error: Aborted
+  doCheck = false;
+
+  meta = {
+    description = "Quirky Assortment of CuTe Kernels";
+    homepage = "https://github.com/Dao-AILab/quack";
+    downloadPage = "https://github.com/Dao-AILab/quack/releases";
+    changelog = "https://github.com/Dao-AILab/quack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      prince213
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2803ff10fc33..9cf4f140995a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16691,6 +16691,8 @@ self: super: with self; {
 
   qtpy = callPackage ../development/python-modules/qtpy { };
 
+  quack-kernels = callPackage ../development/python-modules/quack-kernels { };
+
   quadprog = callPackage ../development/python-modules/quadprog { };
 
   qualysclient = callPackage ../development/python-modules/qualysclient { };
