From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quack-kernels: init at 0.5.0
Date: Mon, 01 Jun 2026 02:43:04 +0000
Message-ID: <526585.patch.6ec9fe086a43@nixpkgs.nixlore.dev>
In-Reply-To: <526585@nixpkgs.nixlore.dev>
References: <526585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526585/commits/6ec9fe086a43ecfaa6a171c9939d2db3b2da5ff5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
(cherry picked from commit 72acec2c9f0c8b3c56abbdbd6bf17fd01cdbc272)
---
 .../python-modules/quack-kernels/default.nix  | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/quack-kernels/default.nix

diff --git a/pkgs/development/python-modules/quack-kernels/default.nix b/pkgs/development/python-modules/quack-kernels/default.nix
new file mode 100644
index 000000000000..b817693d6d55
--- /dev/null
+++ b/pkgs/development/python-modules/quack-kernels/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  apache-tvm-ffi,
+  einops,
+  nvidia-cutlass-dsl,
+  torch,
+  torch-c-dlpack-ext,
+
+  # optional-dependencies
+  # nvidia-matmul-heuristics,
+  jax,
+  # jax-tvm-ffi,
+  pandas,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "quack-kernels";
+  version = "0.5.0";
+  pyproject = true;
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
+  pythonImportsCheck = [ "quack" ];
+
+  # Fatal Python error: Aborted
+  doCheck = false;
+
+  meta = {
+    description = "Quirky Assortment of CuTe Kernels";
+    homepage = "https://github.com/Dao-AILab/quack";
+    changelog = "https://github.com/Dao-AILab/quack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      prince213
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8e1bac97cb1..3322d1d3dd42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15875,6 +15875,8 @@ self: super: with self; {
 
   qtpy = callPackage ../development/python-modules/qtpy { };
 
+  quack-kernels = callPackage ../development/python-modules/quack-kernels { };
+
   quadprog = callPackage ../development/python-modules/quadprog { };
 
   qualysclient = callPackage ../development/python-modules/qualysclient { };
