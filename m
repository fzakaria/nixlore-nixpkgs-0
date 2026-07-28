From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nvmath-python: init at 1.0.0
Date: Tue, 28 Jul 2026 11:23:43 +0000
Message-ID: <546633.patch.315c64a994f0@nixpkgs.nixlore.dev>
In-Reply-To: <546633@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633/commits/315c64a994f0ab146d928df10beb9f8726bfbedc
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 .../python-modules/nvmath-python/default.nix  | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvmath-python/default.nix

diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
new file mode 100644
index 000000000000..6797e1a17a5e
--- /dev/null
+++ b/pkgs/development/python-modules/nvmath-python/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cudaPackages_13_1,
+  cython,
+  setuptools,
+  tomli,
+
+  # dependencies
+  cuda-bindings,
+  cuda-core,
+  cuda-pathfinder,
+  numpy,
+
+  cudaSupport ? config.cudaSupport,
+}:
+
+buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (finalAttrs: {
+  pname = "nvmath-python";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvmath-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RpgEX6IFBw35TED3mb8ibLc0o15ciMNwX+LuIrlClqg=";
+  };
+
+  postPatch = ''
+    # FIX:
+    # > ERROR Unmet dependencies (checked against /nix/store/XXX-python3-3.14.6/bin/python3.14):
+    # >       cuda-toolkit[cudart,nvcc]<14,>=13.1
+    # >             wanted: <14,>=13.1
+    # >              found: not installed
+    sed -i '/cuda-toolkit/d' pyproject.toml
+  '';
+
+  build-system = [
+    cudaPackages_13_1.cudatoolkit
+    cython
+    setuptools
+    tomli
+  ];
+
+  dependencies = [
+    cuda-bindings
+    cuda-core
+    cuda-pathfinder
+    numpy
+  ];
+
+  nativeBuildInputs = [
+    cudaPackages_13_1.cudatoolkit
+  ];
+
+  buildInputs = [
+    cudaPackages_13_1.cudatoolkit
+  ];
+
+  pythonImportsCheck = [
+    "nvmath"
+  ];
+
+  meta = {
+    description = "NVIDIA Math Libraries for the Python Ecosystem";
+    homepage = "https://pypi.org/project/nvmath-python";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+    broken = !cudaSupport;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c065827c42c..aa62be3087ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11954,6 +11954,8 @@ self: super: with self; {
 
   nvidia-ml-py = callPackage ../development/python-modules/nvidia-ml-py { };
 
+  nvmath-python = callPackage ../development/python-modules/nvmath-python { };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
