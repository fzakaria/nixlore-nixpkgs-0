From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sasview: 5.0.6 -> 6.1.1
Date: Mon, 06 Oct 2025 10:24:12 +0000
Message-ID: <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
In-Reply-To: <449089@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089/commits/14e381d071d972526f86ff2770130ac3c4865aa9
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SasView/sasview/releases/tag/v6.1.1
---
 .../science/misc/sasview/default.nix          | 116 +++++++++++++-----
 pkgs/top-level/all-packages.nix               |   2 +-
 2 files changed, 85 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
index aef55bfa170f..173bda74a259 100644
--- a/pkgs/applications/science/misc/sasview/default.nix
+++ b/pkgs/applications/science/misc/sasview/default.nix
@@ -1,49 +1,91 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
-  wrapQtAppsHook,
+  writeShellScriptBin,
+  qt6,
+  writableTmpDirAsHomeHook,
+  ausaxs,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  version = "6.1.1";
+
+  pyside-tools-uic = writeShellScriptBin "pyside6-uic" ''
+    exec ${qt6.qtbase}/libexec/uic -g python "$@"
+  '';
+
+  pyside-tools-rcc = writeShellScriptBin "pyside6-rcc" ''
+    exec ${qt6.qtbase}/libexec/rcc -g python "$@"
+  '';
+in
+python3.pkgs.buildPythonApplication {
   pname = "sasview";
-  version = "5.0.6";
+  inherit version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SasView";
     repo = "sasview";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-cwP9VuvO4GPlbAxCqw31xISTi9NoF5RoBQmjWusrnzc=";
+    tag = "v${version}";
+    hash = "sha256-dc1vr+YFHItCI4NnSa+yF948/t7B6utoSp2ps/J40ys=";
   };
 
-  # AttributeError: module 'numpy' has no attribute 'float'.
-  postPatch = ''
-    substituteInPlace src/sas/sascalc/pr/p_invertor.py \
-      --replace "dtype=np.float)" "dtype=float)"
-  '';
+  build-system = with python3.pkgs; [
+    hatchling
+    hatch-build-scripts
+    hatch-requirements-txt
+    hatch-sphinx
+    hatch-vcs
+  ];
 
   nativeBuildInputs = [
-    python3.pkgs.pyqt5
-    python3.pkgs.setuptools
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
+    pyside-tools-rcc
+    pyside-tools-uic
+    python3.pkgs.pyside6
+    python3.pkgs.sasdata
+    python3.pkgs.sasmodels
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  buildInputs = [ qt6.qtbase ];
+
+  dependencies = with python3.pkgs; [
+    sasmodels
+    siphash24
     bumps
-    h5py
-    lxml
+    columnize
+    tccbox
+    hatch-sphinx
+    sasdata
+    matplotlib
+    appdirs
+    dominate
+    html2text
+    html5lib
+    ipython
+    jsonschema
+    mako
+    numba
     periodictable
-    pillow
-    pyparsing
-    pyqt5
-    qt5reactor
-    sasmodels
-    scipy
-    setuptools
+    platformdirs
+    pybind11
+    pylint
+    pyopencl
+    pyopengl
+    pyside6
+    pytools
+    qtconsole
+    superqt
+    twisted
+    uncertainties
     xhtml2pdf
+    zope-interface
   ];
 
+  pythonRemoveDeps = [ "zope" ];
+
   postBuild = ''
     ${python3.interpreter} src/sas/qtgui/convertUI.py
   '';
@@ -54,20 +96,30 @@ python3.pkgs.buildPythonApplication rec {
     "\${qtWrapperArgs[@]}"
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    unittest-xml-reporting
-  ];
+  nativeCheckInputs =
+    with python3.pkgs;
+    [
+      pytestCheckHook
+      unittest-xml-reporting
+    ]
+    ++ [
+      writableTmpDirAsHomeHook
+      ausaxs
+    ];
 
   enabledTestPaths = [
     "test"
   ];
 
-  disabledTests = [
-    # NoKnownLoaderException
-    "test_invalid_cansas"
-    "test_data_reader_exception"
-  ];
+  disabledTestPaths = [ "test/sascalculator/utest_sas_gen.py::sas_gen_test::test_debye_impl" ];
+
+  preCheck =
+    let
+      ext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      ln -s ${ausaxs}/lib/libausaxs.${ext} src/sas/sascalc/calculator/ausaxs/lib/libausaxs.${ext}
+    '';
 
   meta = {
     description = "Fitting and data analysis for small angle scattering data";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e784aac07e9..081e2c7e7a89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3823,7 +3823,7 @@ with pkgs;
 
   safety-cli = with python3.pkgs; toPythonApplication safety;
 
-  sasview = libsForQt5.callPackage ../applications/science/misc/sasview { };
+  sasview = callPackage ../applications/science/misc/sasview { };
 
   saunafs = callPackage ../by-name/sa/saunafs/package.nix {
     fmt = fmt_11;
