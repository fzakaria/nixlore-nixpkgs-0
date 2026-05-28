From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Thu, 28 May 2026 08:39:39 +0000
Message-ID: <525141.patch.54e11c635661@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/54e11c6356610c0cd15e21deb5adfc19f573d329
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-library-dirs.patch                   | 13 +++++
 .../torch-memory-saver/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch
 create mode 100644 pkgs/development/python-modules/torch-memory-saver/default.nix

diff --git a/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch b/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch
new file mode 100644
index 000000000000..f84291d2a89b
--- /dev/null
+++ b/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch
@@ -0,0 +1,13 @@
+--- a/setup.py
++++ b/setup.py
+@@ -105,8 +105,8 @@
+     else:  # cuda
+         include_dirs = [str((platform_home / 'include').resolve())]
+         library_dirs = [
+-            str((platform_home / 'lib64').resolve()),
+-            str((platform_home / 'lib64/stubs').resolve()),
++            str((platform_home / 'lib').resolve()),
++            str((platform_home / 'lib/stubs').resolve()),
+         ]
+         libraries = ['cuda', 'cudart']
+         platform_macros = [('USE_CUDA', '1')]
diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
new file mode 100644
index 000000000000..b43d2e22b216
--- /dev/null
+++ b/pkgs/development/python-modules/torch-memory-saver/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+  symlinkJoin,
+
+  setuptools,
+  torch,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "torch-memory-saver";
+  version = "0.0.9.post1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fzyzcjy";
+    repo = "torch_memory_saver";
+    # branch 0.0.9.post1
+    rev = "0c88c358824bd304daeec34ac792a55e3fa2c1f2";
+    hash = "sha256-xYkHhfCj3cOzAK5pmWCDfRw5FL8BzBkeUaDnqVlmSiY=";
+  };
+
+  patches = [
+    ./cuda-library-dirs.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    torch
+  ];
+
+  pythonImportsCheck = [ "torch_memory_saver" ];
+
+  env = {
+    TMS_CUDA_MAJOR = cudaPackages.cudaMajorVersion;
+    CUDA_HOME = symlinkJoin {
+      name = "cudatoolkit-joined";
+      paths = [
+        cudaPackages.cuda_nvcc # crt/host_defines.h
+        cudaPackages.cuda_cudart # cuda_runtime_api.h
+      ];
+    };
+  };
+
+  meta = {
+    description = "Library that allows tensor memory to be temporarily released and resumed later";
+    homepage = "https://github.com/fzyzcjy/torch_memory_saver";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfc4fee42275..dc45de2091c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19824,6 +19824,8 @@ self: super: with self; {
 
   torch-geometric = callPackage ../development/python-modules/torch-geometric { };
 
+  torch-memory-saver = callPackage ../development/python-modules/torch-memory-saver { };
+
   # Required to test triton
   torch-no-triton = self.torch.override { tritonSupport = false; };
 
