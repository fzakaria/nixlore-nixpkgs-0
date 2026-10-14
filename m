From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.nvtx: init at 0.2.16
Date: Wed, 14 Oct 2026 00:56:20 +0000
Message-ID: <573836.patch.37da3fce0742@nixpkgs.nixlore.dev>
In-Reply-To: <573836@nixpkgs.nixlore.dev>
References: <573836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836/commits/37da3fce07428c4f49cfbecc7fe504f683b7360d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built from python/ in the NVTX source used by cudaPackages.nvtx, against the C headers next to it. It doesn't use
the C/C++ build, so it takes cudaPackages_13.nvtx (any set from CUDA 12.9 on has the same source build) only for its
source and versions, and works whatever the default cudaPackages is.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/nvtx/default.nix           | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvtx/default.nix

diff --git a/pkgs/development/python-modules/nvtx/default.nix b/pkgs/development/python-modules/nvtx/default.nix
new file mode 100644
index 000000000000..c17cacd84e2b
--- /dev/null
+++ b/pkgs/development/python-modules/nvtx/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  nvtx, # cudaPackages.nvtx, built from source
+
+  # build-system
+  cython,
+  setuptools,
+  wheel,
+
+  # tests
+  numpy,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "nvtx";
+  version = nvtx.pythonVersion;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # Built from python/ in the NVTX source, against the C headers in c/include next to it; nothing from the C/C++ build
+  # is used.
+  inherit (nvtx) src;
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  build-system = [
+    cython
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+    setuptools # Builds the injection library used by the tests.
+  ];
+
+  # Remove the source of the package to test the installed one.
+  preCheck = ''
+    rm -r src
+  '';
+
+  enabledTestPaths = [ "tests" ];
+
+  pythonImportsCheck = [ "nvtx" ];
+
+  passthru.tests.injection = finalAttrs.finalPackage.overrideAttrs {
+    pytestFlags = [ "--enable-injection" ];
+  };
+
+  meta = {
+    description = "Python code annotation library";
+    homepage = "https://nvidia.github.io/NVTX/python/";
+    changelog = "https://github.com/NVIDIA/NVTX/releases/tag/${finalAttrs.src.tag}";
+    inherit (nvtx.meta)
+      license
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c95685d0173..321624f92883 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12412,6 +12412,12 @@ self: super: with self; {
 
   nvmath-python = callPackage ../development/python-modules/nvmath-python { };
 
+  nvtx = callPackage ../development/python-modules/nvtx {
+    # Only for its source and versions. Every CUDA package set from 12.9 on has the same source build, while earlier
+    # ones (possibly the default cudaPackages) use the redistributable.
+    nvtx = pkgs.cudaPackages_13.nvtx;
+  };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
