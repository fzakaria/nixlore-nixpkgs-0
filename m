From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.arviz-base: init at 0.8.2
Date: Fri, 16 Jan 2026 15:24:42 +0000
Message-ID: <480728.patch.edb6420223c6@nixpkgs.nixlore.dev>
In-Reply-To: <480728@nixpkgs.nixlore.dev>
References: <480728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480728/commits/edb6420223c6e28f45938697d797d137d6a07f37
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arviz-base/default.nix     | 120 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/python-modules/arviz-base/default.nix

diff --git a/pkgs/development/python-modules/arviz-base/default.nix b/pkgs/development/python-modules/arviz-base/default.nix
new file mode 100644
index 000000000000..5ff4601940eb
--- /dev/null
+++ b/pkgs/development/python-modules/arviz-base/default.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  flit-core,
+
+  # dependencies
+  numpy,
+  typing-extensions,
+  xarray,
+
+  # optional-dependencies
+  black,
+  build,
+  isort,
+  mypy,
+  pre-commit,
+  cloudpickle,
+  h5netcdf,
+  jupyter-sphinx,
+  myst-nb,
+  myst-parser,
+  numpydoc,
+  sphinx,
+  sphinx-book-theme,
+  sphinx-copybutton,
+  sphinx-design,
+  netcdf4,
+  pytest,
+  pytest-cov,
+  scipy,
+  zarr,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "arviz-base";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "arviz-devs";
+    repo = "arviz-base";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g2DmhYqO9dgvDZwAXXSDFn5wHU0BvxXNgOzk6mmEmsw=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    numpy
+    typing-extensions
+    xarray
+  ];
+
+  optional-dependencies = {
+    check = [
+      black
+      build
+      # docstub
+      isort
+      mypy
+      pre-commit
+    ];
+    ci = [
+      cloudpickle
+      pre-commit
+    ];
+    doc = [
+      h5netcdf
+      jupyter-sphinx
+      myst-nb
+      myst-parser
+      numpydoc
+      sphinx
+      sphinx-book-theme
+      sphinx-copybutton
+      sphinx-design
+    ];
+    h5netcdf = [
+      h5netcdf
+    ];
+    netcdf4 = [
+      netcdf4
+    ];
+    test = [
+      pytest
+      pytest-cov
+      scipy
+      xarray
+    ];
+    zarr = [
+      zarr
+    ];
+  };
+
+  pythonImportsCheck = [ "arviz_base" ];
+
+  nativeCheckInputs = [
+    h5netcdf
+    netcdf4
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Base ArviZ features and converters";
+    homepage = "https://github.com/arviz-devs/arviz-base";
+    changelog = "https://github.com/arviz-devs/arviz-base/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ed705affa04..16043059c1cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -962,6 +962,8 @@ self: super: with self; {
 
   arviz = callPackage ../development/python-modules/arviz { };
 
+  arviz-base = callPackage ../development/python-modules/arviz-base { };
+
   arxiv = callPackage ../development/python-modules/arxiv { };
 
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
