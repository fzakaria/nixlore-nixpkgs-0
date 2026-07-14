From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-dlfw-inspect: init at 0.2
Date: Tue, 14 Jul 2026 10:01:39 +0000
Message-ID: <541747.patch.2836ccdacca3@nixpkgs.nixlore.dev>
In-Reply-To: <541747@nixpkgs.nixlore.dev>
References: <541747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541747/commits/2836ccdacca342b6247de491122f9dbe6e331a82
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-dlfw-inspect/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-dlfw-inspect/default.nix

diff --git a/pkgs/development/python-modules/nvidia-dlfw-inspect/default.nix b/pkgs/development/python-modules/nvidia-dlfw-inspect/default.nix
new file mode 100644
index 000000000000..3bf39abcaa82
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-dlfw-inspect/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  torch,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nvidia-dlfw-inspect";
+  version = "0.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvidia-dlfw-inspect";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CYhytl6z/XajR613/N5x3ztNEzI8+HUKfw+9qCKZGJI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    torch
+  ];
+
+  pythonImportsCheck = [
+    "nvdlfw_inspect"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Debugging and inspection tool for deep learning frameworks including Transformer Engine, Megatron-LM, and NeMo";
+    homepage = "https://github.com/NVIDIA/nvidia-dlfw-inspect";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ebecb4e6a12..aa6c4cdceab6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11915,6 +11915,8 @@ self: super: with self; {
     callPackage ../development/python-modules/nvidia-cutlass-dsl-libs-base
       { };
 
+  nvidia-dlfw-inspect = callPackage ../development/python-modules/nvidia-dlfw-inspect { };
+
   nvidia-dlprof-pytorch-nvtx =
     callPackage ../development/python-modules/nvidia-dlprof-pytorch-nvtx
       { };
