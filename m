From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ultranest: init at 4.6.3
Date: Sat, 24 Oct 2026 10:59:05 +0000
Message-ID: <578279.patch.f0f9f14f1f81@nixpkgs.nixlore.dev>
In-Reply-To: <578279@nixpkgs.nixlore.dev>
References: <578279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578279/commits/f0f9f14f1f8192bec0a133967e6948304a0845a2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/ultranest/default.nix      | 89 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/ultranest/default.nix

diff --git a/pkgs/development/python-modules/ultranest/default.nix b/pkgs/development/python-modules/ultranest/default.nix
new file mode 100644
index 000000000000..5426d3927f8e
--- /dev/null
+++ b/pkgs/development/python-modules/ultranest/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  numpy,
+  setuptools,
+
+  # dependencies
+  corner,
+  h5py,
+  matplotlib,
+  scipy,
+  six,
+
+  # tests
+  pandas,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ultranest";
+  version = "4.6.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JohannesBuchner";
+    repo = "UltraNest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uJxY2npTmmN6Xn9K6H3JmBMiYQBdqZrvO70Pc6OnUrU=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  # Only needed at build time
+  pythonRemoveDeps = [ "cython" ];
+  dependencies = [
+    corner
+    h5py
+    matplotlib
+    numpy
+    scipy
+    six
+  ];
+
+  pythonImportsCheck = [ "ultranest" ];
+
+  nativeCheckInputs = [
+    pandas
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -rf ultranest
+    export MPLBACKEND=Agg
+  '';
+
+  pytestFlags = [
+    "-o"
+    "addopts="
+  ];
+
+  disabledTests = [
+    # ModuleNotFoundError: No module named 'getdist'
+    "test_hdi"
+  ];
+
+  disabledTestPaths = [
+    # Requires torch and joblib (optional simulation-based inference helpers)
+    "tests/test_minisbi.py"
+  ];
+
+  meta = {
+    description = "Fit and compare complex models reliably and rapidly with advanced nested sampling";
+    homepage = "https://github.com/JohannesBuchner/UltraNest";
+    changelog = "https://github.com/JohannesBuchner/UltraNest/blob/${finalAttrs.src.tag}/HISTORY.rst";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..ae0e70d93966 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22068,6 +22068,8 @@ self: super: with self; {
 
   ultralytics-thop = callPackage ../development/python-modules/ultralytics-thop { };
 
+  ultranest = callPackage ../development/python-modules/ultranest { };
+
   umalqurra = callPackage ../development/python-modules/umalqurra { };
 
   umap-learn = callPackage ../development/python-modules/umap-learn { };
