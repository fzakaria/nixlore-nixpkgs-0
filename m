From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.sigima: init at 1.1.4
Date: Thu, 18 Jun 2026 11:16:31 +0000
Message-ID: <532949.patch.57d8b012ec5e@nixpkgs.nixlore.dev>
In-Reply-To: <532949@nixpkgs.nixlore.dev>
References: <532949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949/commits/57d8b012ec5e0ee08afba125258768fe9ee484d9
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../python-modules/sigima/default.nix         | 137 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 139 insertions(+)
 create mode 100644 pkgs/development/python-modules/sigima/default.nix

diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
new file mode 100644
index 000000000000..234d3967c616
--- /dev/null
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  guidata,
+  makefun,
+  numpy,
+  packaging,
+  pandas,
+  pywavelets,
+  scikit-image,
+  scipy,
+  typing-extensions,
+
+  # optional-dependencies
+  babel,
+  build,
+  coverage,
+  pre-commit,
+  pylint,
+  ruff,
+  wheel,
+  matplotlib,
+  myst-nb,
+  myst-parser,
+  opencv-python-headless,
+  plotpy,
+  pydata-sphinx-theme,
+  pyqt5,
+  qtpy,
+  sphinx,
+  sphinx-copybutton,
+  sphinx-design,
+  sphinx-gallery,
+  sphinx-intl,
+  pytest,
+  pytest-xvfb,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sigima";
+  version = "1.1.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DataLab-Platform";
+    repo = "Sigima";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AQrUn/WgWZ5W9Lrg4TJjerEZvGDH1wKL2WbeP3sGjrE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    guidata
+    makefun
+    numpy
+    packaging
+    pandas
+    pywavelets
+    scikit-image
+    scipy
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    dev = [
+      babel
+      build
+      coverage
+      pre-commit
+      pylint
+      ruff
+      setuptools
+      wheel
+    ];
+    doc = [
+      matplotlib
+      myst-nb
+      myst-parser
+      opencv-python-headless
+      plotpy
+      pydata-sphinx-theme
+      pyqt5
+      qtpy
+      sphinx
+      sphinx-copybutton
+      sphinx-design
+      sphinx-gallery
+      sphinx-intl
+    ];
+    opencv = [
+      opencv-python-headless
+    ];
+    qt = [
+      plotpy
+      pyqt5
+      qtpy
+    ];
+    test = [
+      pytest
+      pytest-xvfb
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [
+    "scipy"
+  ];
+
+  pythonImportsCheck = [
+    "sigima"
+  ];
+
+  meta = {
+    description = "Scientific computing engine for 1D signals and 2D images";
+    homepage = "https://github.com/DataLab-Platform/Sigima";
+    changelog = "https://github.com/DataLab-Platform/Sigima/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bff7c953aa8..9545d4bf6c7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18033,6 +18033,8 @@ self: super: with self; {
 
   sievelib = callPackage ../development/python-modules/sievelib { };
 
+  sigima = callPackage ../development/python-modules/sigima { };
+
   signalrcore = callPackage ../development/python-modules/signalrcore { };
 
   signalslot = callPackage ../development/python-modules/signalslot { };
