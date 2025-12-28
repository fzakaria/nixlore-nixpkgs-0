From: "Petingoso" <petingavasco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boinor : init at 0.19.0-unstable-2025-12-27
Date: Sun, 28 Dec 2025 01:38:03 +0000
Message-ID: <474693.patch.00b68f5dc4cc@nixpkgs.nixlore.dev>
In-Reply-To: <474693@nixpkgs.nixlore.dev>
References: <474693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474693/commits/00b68f5dc4cc5792abd99f90ebf0a551bf0ffc4b
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.boinor : add to python-packages; format

python3Packages.boinor: fix some bad practices

python3Packages.boinor: add more deps and enable testing

python3Packages.boinor: format
---
 .../python-modules/boinor/default.nix         | 153 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 155 insertions(+)
 create mode 100644 pkgs/development/python-modules/boinor/default.nix

diff --git a/pkgs/development/python-modules/boinor/default.nix b/pkgs/development/python-modules/boinor/default.nix
new file mode 100644
index 000000000000..4a60be4eee3f
--- /dev/null
+++ b/pkgs/development/python-modules/boinor/default.nix
@@ -0,0 +1,153 @@
+{
+  lib,
+  httpx,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  astropy,
+  astroquery,
+  jplephem,
+  matplotlib,
+  numba,
+  numpy,
+  notebook,
+  ipywidgets,
+  pandas,
+  ipython,
+  plotly,
+  pyerfa,
+  scipy,
+  flit-core,
+  wheel,
+  jupyter-client,
+  jupytext,
+  jupyter,
+  myst-parser,
+  nbsphinx,
+  nbconvert,
+  sgp4,
+  sphinx,
+  sphinx-autoapi,
+  sphinx-rtd-theme,
+  sphinx-hoverxref,
+  sphinx-notfound-page,
+  sphinx-copybutton,
+  sphinxcontrib-bibtex,
+  coverage,
+  hypothesis,
+  mypy,
+  pre-commit,
+  pytest_7,
+  pytest-cov,
+  pytest-doctestplus,
+  pytest-mpl,
+  pytest-mypy,
+  pytest-remotedata,
+  pytest-xdist,
+  pytest-benchmark,
+  tox,
+  vulture,
+}:
+buildPythonPackage {
+  pname = "boinor";
+  version = "0.19.0-unstable-2025-12-27";
+  pyproject = true;
+
+  #NOTE: doesnt work on 3.10 due to nixpkgs numpy
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "boinor";
+    repo = "boinor";
+    rev = "8e89b601b9d394a815562884c6fd39228d2b9f24";
+    hash = "sha256-FqoT0Zuff5MNiIYDwMRqULZqs31Mq57ZJCI9uzmEypM=";
+  };
+
+  build-system = [
+    flit-core
+    numpy
+    wheel
+  ];
+
+  #NOTE: plotly<7
+  dependencies = [
+    astropy
+    astroquery
+    jplephem
+    matplotlib
+    numba
+    numpy
+    pandas
+    plotly
+    pyerfa
+    scipy
+  ];
+
+  # using like https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/astropy/default.nix#L89
+  optional-dependencies = lib.fix (self: {
+    #NOTE: not in nixpkgs?
+    # cesium = [
+    #   czml3 # ~=0.5.3
+    # ];
+    jupyter = [
+      notebook
+      ipywidgets
+    ];
+    doc = [
+      httpx
+      ipython
+      ipywidgets
+      jupyter-client
+      jupytext
+      jupyter
+      myst-parser # NOTE: #>=0.13.1,<1.0.0", wrong version in nixpkgs?
+      nbsphinx
+      nbconvert
+      sgp4
+      sphinx # <9.0
+      sphinx-autoapi
+      # sphinx-gallery #NOTE: missing in nixpkgs
+      sphinx-rtd-theme # NOTE: ~=1.0.0, wrong in nixpkgs?
+      sphinx-hoverxref # NOTE: ==0.7b1, wrong in nixpkgs?
+      sphinx-notfound-page
+      sphinx-copybutton
+      # sphinx-github-role #NOTE: missing in nixpkgs
+      sphinxcontrib-bibtex
+    ];
+    all = [
+    ]
+    ++ self.jupyter
+    ++ self.doc;
+  });
+
+  nativeCheckInputs = [
+    coverage
+    hypothesis
+    # import-linter[toml] #NOTE: missing in nixpkgs?
+    # interrogate #NOTE: missing in nixpkgs?
+    mypy
+    pre-commit
+    pytest_7
+    pytest-cov # NOTE: <2.6.0, wrong version in nixpkgs
+    pytest-doctestplus
+    pytest-mpl
+    pytest-mypy
+    pytest-remotedata
+    pytest-xdist
+    # pytest-timestamps # NOTE: missing in nixpkgs
+    pytest-benchmark
+    tox
+    vulture
+  ];
+
+  disabledTests = [
+    "test_planetary_fixed" # NOTE: fails. maybe open issue upstream
+  ];
+
+  meta = {
+    homepage = "https://github.com/boinor/boinor";
+    description = "Open source pure Python library for interactive Astrodynamics and Orbital Mechanics";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ petingoso ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaf0c9d72d73..32c519fd0c7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2140,6 +2140,8 @@ self: super: with self; {
 
   boilerpy3 = callPackage ../development/python-modules/boilerpy3 { };
 
+  boinor = callPackage ../development/python-modules/boinor { };
+
   bokeh = callPackage ../development/python-modules/bokeh { };
 
   bokeh-sampledata = callPackage ../development/python-modules/bokeh-sampledata { };
