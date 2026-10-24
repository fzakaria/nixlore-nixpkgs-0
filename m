From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.radvel: init at 1.6.7
Date: Sat, 24 Oct 2026 10:59:06 +0000
Message-ID: <578279.patch.7e63c40f4c8e@nixpkgs.nixlore.dev>
In-Reply-To: <578279@nixpkgs.nixlore.dev>
References: <578279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578279/commits/7e63c40f4c8e7925699c02bad12f7ebf2a6bd202
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/radvel/default.nix         | 164 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 166 insertions(+)
 create mode 100644 pkgs/development/python-modules/radvel/default.nix

diff --git a/pkgs/development/python-modules/radvel/default.nix b/pkgs/development/python-modules/radvel/default.nix
new file mode 100644
index 000000000000..5e3aa47ce9ed
--- /dev/null
+++ b/pkgs/development/python-modules/radvel/default.nix
@@ -0,0 +1,164 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  cython,
+  numpy,
+  setuptools,
+
+  # dependencies
+  astropy,
+  corner,
+  dill,
+  emcee,
+  h5py,
+  jinja2,
+  matplotlib,
+  multiprocess,
+  pandas,
+  python-dateutil,
+  scipy,
+  tables,
+  ultranest,
+
+  # optional-dependencies
+  aiosqlite,
+  fastapi,
+  httpx,
+  pydantic,
+  pydantic-settings,
+  python-multipart,
+  uvicorn,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "radvel";
+  version = "1.6.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "California-Planet-Search";
+    repo = "radvel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y99p7aDWB6Ea3BrVHalKDaYHl4J14w9i1pPc+GpTCGo=";
+  };
+
+  postPatch =
+    # Only pinned to build manylinux2014 wheels
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail '"numpy<2.3; python_version < '"'"'3.14'"'"'",' ""
+    ''
+    # nbsphinx is only needed for building the docs
+    + ''
+      substituteInPlace radvel/__init__.py \
+        --replace-fail "import nbsphinx" ""
+    ''
+    # Example data is installed in $out, not in the python interpreter's prefix
+    + ''
+      substituteInPlace radvel/__init__.py \
+        --replace-fail \
+          "os.path.join(sys.prefix, 'radvel_example_data')" \
+          "'$out/radvel_example_data'"
+    '';
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  pythonRemoveDeps = [
+    # Only needed at build time
+    "cython"
+    # Only used for the documentation and the notebook tests
+    "ipykernel"
+    "ipython"
+    "jupyter_client"
+    "nbsphinx"
+  ];
+  dependencies = [
+    astropy
+    corner
+    dill
+    emcee
+    h5py
+    jinja2
+    matplotlib
+    multiprocess
+    numpy
+    pandas
+    python-dateutil
+    scipy
+    tables
+    ultranest
+  ];
+
+  optional-dependencies = {
+    api = [
+      aiosqlite
+      fastapi
+      httpx
+      pydantic
+      pydantic-settings
+      python-multipart
+      uvicorn
+    ]
+    ++ uvicorn.optional-dependencies.standard;
+  };
+
+  pythonImportsCheck = [ "radvel" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    versionCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  preCheck =
+    # Use the compiled extension from the installed package
+    ''
+      cp $out/${python.sitePackages}/radvel/_kepler*.so radvel/
+    ''
+    + ''
+      export HOME=$(mktemp -d)
+      export MPLBACKEND=Agg
+      export PATH=$out/bin:$PATH
+    '';
+
+  pytestFlags = [
+    # Also run the API tests (deselected by default upstream)
+    "-o"
+    "addopts="
+  ];
+
+  disabledTests = [
+    # Flaky under load: relies on the worker stopping within a 1s grace period
+    # AssertionError: assert 'cancelled by...process group' == 'cancelled by client'
+    "test_a_job_submitted_after_a_cancel_still_runs"
+  ];
+
+  disabledTestPaths = [
+    # Requires nbconvert and the docs notebooks
+    "radvel/tests/test_nb.py"
+  ];
+
+  meta = {
+    description = "General toolkit for modeling radial velocities";
+    homepage = "https://github.com/California-Planet-Search/radvel";
+    changelog = "https://github.com/California-Planet-Search/radvel/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "radvel";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae0e70d93966..232e1006c9b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17920,6 +17920,8 @@ self: super: with self; {
 
   radixtarget = callPackage ../development/python-modules/radixtarget { };
 
+  radvel = callPackage ../development/python-modules/radvel { };
+
   radon = callPackage ../development/python-modules/radon { };
 
   railroad-diagrams = callPackage ../development/python-modules/railroad-diagrams { };
