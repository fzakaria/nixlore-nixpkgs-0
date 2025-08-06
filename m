From: "Hendrik Heil" <hendrik@stafftastic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.datamapplot: init at 0.6.3
Date: Wed, 06 Aug 2025 09:55:35 +0000
Message-ID: <431406.patch.ae003a5026e6@nixpkgs.nixlore.dev>
In-Reply-To: <431406@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406/commits/ae003a5026e6466f2bb2b3598dc5eff42c0527e8
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamapplot/default.nix    | 98 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/development/python-modules/datamapplot/default.nix

diff --git a/pkgs/development/python-modules/datamapplot/default.nix b/pkgs/development/python-modules/datamapplot/default.nix
new file mode 100644
index 000000000000..d7b3dc009c60
--- /dev/null
+++ b/pkgs/development/python-modules/datamapplot/default.nix
@@ -0,0 +1,98 @@
+{
+  buildPythonPackage,
+  colorcet,
+  colorspacious,
+  dask,
+  datashader,
+  fetchFromGitHub,
+  importlib-resources,
+  jinja2,
+  lib,
+  matplotlib,
+  numba,
+  numpy,
+  platformdirs,
+  pyarrow,
+  pylabeladjust,
+  rcssmin,
+  requests,
+  rjsmin,
+  scikit-image,
+  scikit-learn,
+  setuptools,
+  typing-extensions,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "datamapplot";
+  version = "0.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TutteInstitute";
+    repo = "datamapplot";
+    tag = "release-${version}";
+    hash = "sha256-C3quac3gW3X/I3pPwaK2svK8qvmzMkgy/bgRqREH9VA=";
+  };
+
+  pythonRelaxDeps = [ "dask" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorcet
+    colorspacious
+    dask
+    datashader
+    importlib-resources
+    jinja2
+    matplotlib
+    numba
+    numpy
+    pyarrow
+    pylabeladjust
+    requests
+    rcssmin
+    rjsmin
+    scikit-image
+    scikit-learn
+    platformdirs
+    typing-extensions
+  ]
+  ++ dask.optional-dependencies.complete;
+
+  pythonImportsCheck = [ "datamapplot" ];
+
+  nativeCheckInputs = [
+    # numba caches some compiled functions in the home dir
+    # See https://github.com/numba/numba/issues/4032#issuecomment-488102702
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # network access
+    "test_plot_wikipedia"
+
+    # requires package to be installed (i.e. pip install -e .)
+    # to be able to execute dmp_offline_cache from console_scripts defined in setup.cfg
+    "test_import_no_clobber"
+    "test_import_clobber_partial"
+    "test_import_no_confirm"
+    "test_export_no_clobber"
+    "test_export_clobber_partial"
+    "test_export_no_confirm"
+    "test_bail_stdin_closed"
+  ];
+
+  meta = {
+    changelog = "https://github.com/TutteInstitute/datamapplot/releases/tag/release-${version}";
+    description = "Library for presentation and publication ready plots of data maps";
+    homepage = "https://github.com/TutteInstitute/datamapplot";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hendrikheil ];
+    mainProgram = "dmp_offline_cache";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 044fea30c040..88600e78308e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3331,6 +3331,8 @@ self: super: with self; {
 
   datalad-next = callPackage ../development/python-modules/datalad-next { };
 
+  datamapplot = callPackage ../development/python-modules/datamapplot { };
+
   datamodel-code-generator = callPackage ../development/python-modules/datamodel-code-generator { };
 
   datamodeldict = callPackage ../development/python-modules/datamodeldict { };
