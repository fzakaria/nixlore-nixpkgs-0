From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: move to pkgs/by-name
Date: Wed, 13 May 2026 21:42:42 +0000
Message-ID: <519931.patch.f69daf75e71a@nixpkgs.nixlore.dev>
In-Reply-To: <519931@nixpkgs.nixlore.dev>
References: <519931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519931/commits/f69daf75e71a98aa0faf35ae143afd6ae3aa8edb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/imlibsetroot/default.nix         |  48 -------
 .../science/misc/sasview/default.nix          | 131 ------------------
 pkgs/by-name/im/imlibsetroot/package.nix      |  48 +++++++
 pkgs/by-name/jk/jkqtplotter/package.nix       |  36 +++++
 pkgs/by-name/mi/minizinc/gecode.msc           |  16 +++
 pkgs/by-name/mi/minizinc/package.nix          |  85 ++++++++++++
 pkgs/by-name/mi/minizinc/simple-test/aust.mzn |  20 +++
 .../mi/minizinc/simple-test/default.nix       |  22 +++
 pkgs/by-name/mi/minizinc/simple-test/loan.mzn |  24 ++++
 .../by-name/mi/minizinc/simple-test/loan1.dzn |   3 +
 .../mi/minizinc/simple-test/nqueens.mzn       |   9 ++
 pkgs/by-name/op/opencolorio/package.nix       |  94 +++++++++++++
 pkgs/by-name/sa/sasview/package.nix           | 131 ++++++++++++++++++
 pkgs/by-name/su/suitesparse/package.nix       | 120 ++++++++++++++++
 pkgs/by-name/tw/twilight/package.nix          |  41 ++++++
 .../libraries/jkqtplotter/default.nix         |  36 -----
 .../libraries/opencolorio/default.nix         |  94 -------------
 .../science/math/suitesparse/default.nix      | 120 ----------------
 pkgs/development/tools/minizinc/default.nix   |  85 ------------
 pkgs/development/tools/minizinc/gecode.msc    |  16 ---
 .../tools/minizinc/simple-test/aust.mzn       |  20 ---
 .../tools/minizinc/simple-test/default.nix    |  22 ---
 .../tools/minizinc/simple-test/loan.mzn       |  24 ----
 .../tools/minizinc/simple-test/loan1.dzn      |   3 -
 .../tools/minizinc/simple-test/nqueens.mzn    |   9 --
 pkgs/tools/graphics/twilight/default.nix      |  41 ------
 pkgs/top-level/all-packages.nix               |  14 --
 27 files changed, 649 insertions(+), 663 deletions(-)
 delete mode 100644 pkgs/applications/graphics/imlibsetroot/default.nix
 delete mode 100644 pkgs/applications/science/misc/sasview/default.nix
 create mode 100644 pkgs/by-name/im/imlibsetroot/package.nix
 create mode 100644 pkgs/by-name/jk/jkqtplotter/package.nix
 create mode 100644 pkgs/by-name/mi/minizinc/gecode.msc
 create mode 100644 pkgs/by-name/mi/minizinc/package.nix
 create mode 100644 pkgs/by-name/mi/minizinc/simple-test/aust.mzn
 create mode 100644 pkgs/by-name/mi/minizinc/simple-test/default.nix
 create mode 100644 pkgs/by-name/mi/minizinc/simple-test/loan.mzn
 create mode 100644 pkgs/by-name/mi/minizinc/simple-test/loan1.dzn
 create mode 100644 pkgs/by-name/mi/minizinc/simple-test/nqueens.mzn
 create mode 100644 pkgs/by-name/op/opencolorio/package.nix
 create mode 100644 pkgs/by-name/sa/sasview/package.nix
 create mode 100644 pkgs/by-name/su/suitesparse/package.nix
 create mode 100644 pkgs/by-name/tw/twilight/package.nix
 delete mode 100644 pkgs/development/libraries/jkqtplotter/default.nix
 delete mode 100644 pkgs/development/libraries/opencolorio/default.nix
 delete mode 100644 pkgs/development/libraries/science/math/suitesparse/default.nix
 delete mode 100644 pkgs/development/tools/minizinc/default.nix
 delete mode 100644 pkgs/development/tools/minizinc/gecode.msc
 delete mode 100644 pkgs/development/tools/minizinc/simple-test/aust.mzn
 delete mode 100644 pkgs/development/tools/minizinc/simple-test/default.nix
 delete mode 100644 pkgs/development/tools/minizinc/simple-test/loan.mzn
 delete mode 100644 pkgs/development/tools/minizinc/simple-test/loan1.dzn
 delete mode 100644 pkgs/development/tools/minizinc/simple-test/nqueens.mzn
 delete mode 100644 pkgs/tools/graphics/twilight/default.nix

diff --git a/pkgs/applications/graphics/imlibsetroot/default.nix b/pkgs/applications/graphics/imlibsetroot/default.nix
deleted file mode 100644
index a019120e2fc6..000000000000
--- a/pkgs/applications/graphics/imlibsetroot/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libx11,
-  libxinerama,
-  imlib2,
-}:
-
-stdenv.mkDerivation {
-  pname = "imlibsetroot";
-  version = "1.2";
-  src = fetchurl {
-    url = "https://robotmonkeys.net/wp-content/uploads/2010/03/imlibsetroot-12.tar.gz";
-    sha256 = "8c1b3b7c861e4d865883ec13a96b8e4ab22464a87d4e6c67255b17a88e3cfd1c";
-  };
-
-  buildInputs = [
-    libx11
-    imlib2
-    libxinerama
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    gcc -g imlibsetroot.c -o imlibsetroot              \
-      -I${imlib2.dev}/include -L${imlib2}/lib -lImlib2 \
-      -I${libx11.dev}/include -lXinerama -lX11
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D -m 0755 imlibsetroot -t $out/bin
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Xinerama Aware Background Changer";
-    homepage = "http://robotmonkeys.net/2010/03/30/imlibsetroot/";
-    license = lib.licenses.mitAdvertising;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dwarfmaster ];
-    mainProgram = "imlibsetroot";
-  };
-}
diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
deleted file mode 100644
index 173bda74a259..000000000000
--- a/pkgs/applications/science/misc/sasview/default.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3,
-  fetchFromGitHub,
-  writeShellScriptBin,
-  qt6,
-  writableTmpDirAsHomeHook,
-  ausaxs,
-}:
-
-let
-  version = "6.1.1";
-
-  pyside-tools-uic = writeShellScriptBin "pyside6-uic" ''
-    exec ${qt6.qtbase}/libexec/uic -g python "$@"
-  '';
-
-  pyside-tools-rcc = writeShellScriptBin "pyside6-rcc" ''
-    exec ${qt6.qtbase}/libexec/rcc -g python "$@"
-  '';
-in
-python3.pkgs.buildPythonApplication {
-  pname = "sasview";
-  inherit version;
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "SasView";
-    repo = "sasview";
-    tag = "v${version}";
-    hash = "sha256-dc1vr+YFHItCI4NnSa+yF948/t7B6utoSp2ps/J40ys=";
-  };
-
-  build-system = with python3.pkgs; [
-    hatchling
-    hatch-build-scripts
-    hatch-requirements-txt
-    hatch-sphinx
-    hatch-vcs
-  ];
-
-  nativeBuildInputs = [
-    qt6.wrapQtAppsHook
-    pyside-tools-rcc
-    pyside-tools-uic
-    python3.pkgs.pyside6
-    python3.pkgs.sasdata
-    python3.pkgs.sasmodels
-  ];
-
-  buildInputs = [ qt6.qtbase ];
-
-  dependencies = with python3.pkgs; [
-    sasmodels
-    siphash24
-    bumps
-    columnize
-    tccbox
-    hatch-sphinx
-    sasdata
-    matplotlib
-    appdirs
-    dominate
-    html2text
-    html5lib
-    ipython
-    jsonschema
-    mako
-    numba
-    periodictable
-    platformdirs
-    pybind11
-    pylint
-    pyopencl
-    pyopengl
-    pyside6
-    pytools
-    qtconsole
-    superqt
-    twisted
-    uncertainties
-    xhtml2pdf
-    zope-interface
-  ];
-
-  pythonRemoveDeps = [ "zope" ];
-
-  postBuild = ''
-    ${python3.interpreter} src/sas/qtgui/convertUI.py
-  '';
-
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-  ];
-
-  nativeCheckInputs =
-    with python3.pkgs;
-    [
-      pytestCheckHook
-      unittest-xml-reporting
-    ]
-    ++ [
-      writableTmpDirAsHomeHook
-      ausaxs
-    ];
-
-  enabledTestPaths = [
-    "test"
-  ];
-
-  disabledTestPaths = [ "test/sascalculator/utest_sas_gen.py::sas_gen_test::test_debye_impl" ];
-
-  preCheck =
-    let
-      ext = stdenv.hostPlatform.extensions.sharedLibrary;
-    in
-    ''
-      ln -s ${ausaxs}/lib/libausaxs.${ext} src/sas/sascalc/calculator/ausaxs/lib/libausaxs.${ext}
-    '';
-
-  meta = {
-    description = "Fitting and data analysis for small angle scattering data";
-    homepage = "https://www.sasview.org";
-    changelog = "https://github.com/SasView/sasview/releases/tag/v${version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ rprospero ];
-  };
-}
diff --git a/pkgs/by-name/im/imlibsetroot/package.nix b/pkgs/by-name/im/imlibsetroot/package.nix
new file mode 100644
index 000000000000..a019120e2fc6
--- /dev/null
+++ b/pkgs/by-name/im/imlibsetroot/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libx11,
+  libxinerama,
+  imlib2,
+}:
+
+stdenv.mkDerivation {
+  pname = "imlibsetroot";
+  version = "1.2";
+  src = fetchurl {
+    url = "https://robotmonkeys.net/wp-content/uploads/2010/03/imlibsetroot-12.tar.gz";
+    sha256 = "8c1b3b7c861e4d865883ec13a96b8e4ab22464a87d4e6c67255b17a88e3cfd1c";
+  };
+
+  buildInputs = [
+    libx11
+    imlib2
+    libxinerama
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    gcc -g imlibsetroot.c -o imlibsetroot              \
+      -I${imlib2.dev}/include -L${imlib2}/lib -lImlib2 \
+      -I${libx11.dev}/include -lXinerama -lX11
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D -m 0755 imlibsetroot -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Xinerama Aware Background Changer";
+    homepage = "http://robotmonkeys.net/2010/03/30/imlibsetroot/";
+    license = lib.licenses.mitAdvertising;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ dwarfmaster ];
+    mainProgram = "imlibsetroot";
+  };
+}
diff --git a/pkgs/by-name/jk/jkqtplotter/package.nix b/pkgs/by-name/jk/jkqtplotter/package.nix
new file mode 100644
index 000000000000..5a9d3440c2a4
--- /dev/null
+++ b/pkgs/by-name/jk/jkqtplotter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jkqtplotter";
+  version = "5.0.0-unstable-2025-12-26";
+
+  src = fetchFromGitHub {
+    owner = "jkriege2";
+    repo = "JKQtPlotter";
+    rev = "ff89c53057ab15ac6dd7b9ebfd6713cef0ce9676";
+    hash = "sha256-rx1TWDAXHFo+LgylfkPqWIiHAJ9FKsQ4s9QSFHiBHC8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qttools
+  ];
+
+  meta = {
+    description = "Qt plotting framework";
+    maintainers = [ lib.maintainers.sheepforce ];
+    homepage = "https://github.com/jkriege2/JKQtPlotter";
+    license = lib.licenses.lgpl21Plus;
+  };
+})
diff --git a/pkgs/by-name/mi/minizinc/gecode.msc b/pkgs/by-name/mi/minizinc/gecode.msc
new file mode 100644
index 000000000000..fc0b4a204689
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/gecode.msc
@@ -0,0 +1,16 @@
+{
+    "id": "org.gecode.gecode",
+    "name": "Gecode",
+    "description": "Gecode FlatZinc executable",
+    "version": "VERSION-WILL-BE-REPLACED-BY-JQ",
+    "mznlib": "MZNLIB-WILL-BE-REPLACED-BY-JQ",
+    "executable": "FZN_GECODE-WILL-BE-REPLACED-BY-JQ",
+    "tags": ["cp","int", "float", "set", "restart"],
+    "stdFlags": ["-a","-f","-n","-p","-r","-s","-t"],
+    "supportsMzn": false,
+    "supportsFzn": true,
+    "needsSolns2Out": true,
+    "needsMznExecutable": false,
+    "needsStdlibDir": false,
+    "isGUIApplication": false
+}
diff --git a/pkgs/by-name/mi/minizinc/package.nix b/pkgs/by-name/mi/minizinc/package.nix
new file mode 100644
index 000000000000..3b64b09d4dbb
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  jq,
+  cmake,
+  flex,
+  bison,
+  gecode,
+  mpfr,
+  cbc,
+  zlib,
+}:
+
+let
+  gecode_6_3_0 = gecode.overrideAttrs (_: {
+    version = "6.3.0";
+    src = fetchFromGitHub {
+      owner = "gecode";
+      repo = "gecode";
+      rev = "f7f0d7c273d6844698f01cec8229ebe0b66a016a";
+      hash = "sha256-skf2JEtNkRqEwfHb44WjDGedSygxVuqUixskTozi/5k=";
+    };
+    patches = [ ];
+  });
+in
+let
+  gecode = gecode_6_3_0;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "minizinc";
+  version = "2.9.3";
+
+  src = fetchFromGitHub {
+    owner = "MiniZinc";
+    repo = "libminizinc";
+    rev = finalAttrs.version;
+    sha256 = "sha256-eu2yNRESypXWCn8INTjGwwRXTWdGYvah/hc2iqFKQmw=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    flex
+    jq
+  ];
+
+  buildInputs = [
+    gecode
+    mpfr
+    cbc
+    zlib
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/minizinc/solvers/
+    jq \
+      '.version = "${gecode.version}"
+       | .mznlib = "${gecode}/share/minizinc/gecode/"
+       | .executable = "${gecode}/bin/fzn-gecode"' \
+       ${./gecode.msc} \
+       >$out/share/minizinc/solvers/gecode.msc
+  '';
+
+  passthru.tests = {
+    simple = callPackage ./simple-test { };
+  };
+
+  meta = {
+    homepage = "https://www.minizinc.org/";
+    description = "Medium-level constraint modelling language";
+    longDescription = ''
+      MiniZinc is a medium-level constraint modelling
+      language. It is high-level enough to express most
+      constraint problems easily, but low-level enough
+      that it can be mapped onto existing solvers easily and consistently.
+      It is a subset of the higher-level language Zinc.
+    '';
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/mi/minizinc/simple-test/aust.mzn b/pkgs/by-name/mi/minizinc/simple-test/aust.mzn
new file mode 100644
index 000000000000..73d6dbfb7daa
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/simple-test/aust.mzn
@@ -0,0 +1,20 @@
+% Taken from https://www.minizinc.org/doc-2.7.3/en/modelling.html
+int: nc = 3;
+
+var 1..nc: wa;   var 1..nc: nt;  var 1..nc: sa;   var 1..nc: q;
+var 1..nc: nsw;  var 1..nc: v;   var 1..nc: t;
+
+constraint wa != nt;
+constraint wa != sa;
+constraint nt != sa;
+constraint nt != q;
+constraint sa != q;
+constraint sa != nsw;
+constraint sa != v;
+constraint q != nsw;
+constraint nsw != v;
+solve satisfy;
+
+output ["wa=\(wa)\t nt=\(nt)\t sa=\(sa)\n",
+        "q=\(q)\t nsw=\(nsw)\t v=\(v)\n",
+         "t=", show(t),  "\n"];
diff --git a/pkgs/by-name/mi/minizinc/simple-test/default.nix b/pkgs/by-name/mi/minizinc/simple-test/default.nix
new file mode 100644
index 000000000000..377b61be3756
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/simple-test/default.nix
@@ -0,0 +1,22 @@
+# These tests show that the minizinc build is capable of running the
+# examples in the official tutorial:
+# https://www.minizinc.org/doc-2.7.3/en/modelling.html
+
+{ stdenv, minizinc }:
+
+stdenv.mkDerivation {
+  name = "minizinc-simple-test";
+
+  nativeBuildInputs = [ minizinc ];
+
+  dontInstall = true;
+
+  buildCommand = ''
+    mkdir -p $out
+    minizinc --solver gecode ${./aust.mzn} | tee $out/aust.log
+    minizinc --solver gecode ${./nqueens.mzn} | tee $out/nqueens.log
+    minizinc --solver cbc ${./loan.mzn} ${./loan1.dzn} | tee $out/loan.log
+  '';
+
+  meta.timeout = 10;
+}
diff --git a/pkgs/by-name/mi/minizinc/simple-test/loan.mzn b/pkgs/by-name/mi/minizinc/simple-test/loan.mzn
new file mode 100644
index 000000000000..b3c1b735847e
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/simple-test/loan.mzn
@@ -0,0 +1,24 @@
+% Taken from https://www.minizinc.org/doc-2.7.3/en/modelling.html
+% variables
+var float: R;        % quarterly repayment
+var float: P;        % principal initially borrowed
+var 0.0 .. 10.0: I;  % interest rate (per quarter)
+
+% intermediate variables
+var float: B1; % balance after one quarter
+var float: B2; % balance after two quarters
+var float: B3; % balance after three quarters
+var float: B4; % balance owing at end
+
+constraint B1 = P * (1.0 + I) - R;
+constraint B2 = B1 * (1.0 + I) - R;
+constraint B3 = B2 * (1.0 + I) - R;
+constraint B4 = B3 * (1.0 + I) - R;
+
+solve satisfy;
+
+output [
+ "Borrowing ", show_float(0, 2, P), " at ", show(I*100.0),
+ "% interest, and repaying ", show_float(0, 2, R),
+  "\nper quarter for 1 year leaves ", show_float(0, 2, B4), " owing\n"
+];
diff --git a/pkgs/by-name/mi/minizinc/simple-test/loan1.dzn b/pkgs/by-name/mi/minizinc/simple-test/loan1.dzn
new file mode 100644
index 000000000000..d5fd9dad2e95
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/simple-test/loan1.dzn
@@ -0,0 +1,3 @@
+I = 0.04;
+P = 1000.0;
+R = 260.0;
diff --git a/pkgs/by-name/mi/minizinc/simple-test/nqueens.mzn b/pkgs/by-name/mi/minizinc/simple-test/nqueens.mzn
new file mode 100644
index 000000000000..684702dec11a
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc/simple-test/nqueens.mzn
@@ -0,0 +1,9 @@
+int: n = 8; % The number of queens.
+
+array [1..n] of var 1..n: q;
+
+include "alldifferent.mzn";
+
+constraint alldifferent(q);
+constraint alldifferent(i in 1..n)(q[i] + i);
+constraint alldifferent(i in 1..n)(q[i] - i);
diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
new file mode 100644
index 000000000000..64c6ef1defee
--- /dev/null
+++ b/pkgs/by-name/op/opencolorio/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  expat,
+  yaml-cpp,
+  pystring,
+  imath,
+  minizip-ng,
+  zlib,
+  # Only required on Linux
+  glew,
+  libglut,
+  # Python bindings
+  pythonBindings ? true, # Python bindings
+  python3Packages,
+  # Build apps
+  buildApps ? true, # Utility applications
+  lcms2,
+  openexr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opencolorio";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenColorIO";
+    rev = "v${version}";
+    hash = "sha256-iI32dnGZdizLBOs7IQtmLUYMPWxadvWNeqZjy49AWb0=";
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # these tests don't like being run headless on darwin. no builtin
+    # way of skipping tests so this is what we're reduced to.
+    substituteInPlace tests/cpu/Config_tests.cpp \
+      --replace-fail 'OCIO_ADD_TEST(Config, virtual_display)' 'static void _skip_virtual_display()' \
+      --replace-fail 'OCIO_ADD_TEST(Config, virtual_display_with_active_displays)' 'static void _skip_virtual_display_with_active_displays()'
+
+    # can't just use /tmp like that on macos
+    substituteInPlace tests/cpu/UnitTestUtils.cpp \
+      --replace-fail '"/tmp"' '"'"$(mktemp -d)"'"'
+  '';
+
+  nativeBuildInputs = [ cmake ] ++ lib.optionals pythonBindings [ python3Packages.python ];
+  buildInputs = [
+    expat
+    yaml-cpp
+    pystring
+    imath
+    minizip-ng
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glew
+    libglut
+  ]
+  ++ lib.optionals pythonBindings [
+    python3Packages.python
+    python3Packages.pybind11
+  ]
+  ++ lib.optionals buildApps [
+    lcms2
+    openexr
+  ];
+
+  # Gcc blindly tries to optimize all float operations instead of just marked ones.
+  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122304
+  env.CXXFLAGS = "-ffp-contract=on";
+  cmakeFlags = [
+    "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
+    "-DOCIO_USE_SSE2NEON=OFF"
+    # GPU test fails with: libglut (GPU tests): failed to open display ''
+    "-DOCIO_BUILD_GPU_TESTS=OFF"
+    "-Dminizip-ng_INCLUDE_DIR=${minizip-ng}/include/minizip-ng"
+  ]
+  ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
+  ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
+
+  # precision issues on non-x86
+  doCheck = stdenv.hostPlatform.isx86_64;
+  # Tends to fail otherwise.
+  enableParallelChecking = false;
+
+  meta = {
+    homepage = "https://opencolorio.org";
+    description = "Color management framework for visual effects and animation";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.rytone ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/sa/sasview/package.nix b/pkgs/by-name/sa/sasview/package.nix
new file mode 100644
index 000000000000..173bda74a259
--- /dev/null
+++ b/pkgs/by-name/sa/sasview/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  stdenv,
+  python3,
+  fetchFromGitHub,
+  writeShellScriptBin,
+  qt6,
+  writableTmpDirAsHomeHook,
+  ausaxs,
+}:
+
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
+  pname = "sasview";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SasView";
+    repo = "sasview";
+    tag = "v${version}";
+    hash = "sha256-dc1vr+YFHItCI4NnSa+yF948/t7B6utoSp2ps/J40ys=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatchling
+    hatch-build-scripts
+    hatch-requirements-txt
+    hatch-sphinx
+    hatch-vcs
+  ];
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pyside-tools-rcc
+    pyside-tools-uic
+    python3.pkgs.pyside6
+    python3.pkgs.sasdata
+    python3.pkgs.sasmodels
+  ];
+
+  buildInputs = [ qt6.qtbase ];
+
+  dependencies = with python3.pkgs; [
+    sasmodels
+    siphash24
+    bumps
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
+    periodictable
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
+    xhtml2pdf
+    zope-interface
+  ];
+
+  pythonRemoveDeps = [ "zope" ];
+
+  postBuild = ''
+    ${python3.interpreter} src/sas/qtgui/convertUI.py
+  '';
+
+  dontWrapQtApps = true;
+
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
+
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
+
+  enabledTestPaths = [
+    "test"
+  ];
+
+  disabledTestPaths = [ "test/sascalculator/utest_sas_gen.py::sas_gen_test::test_debye_impl" ];
+
+  preCheck =
+    let
+      ext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      ln -s ${ausaxs}/lib/libausaxs.${ext} src/sas/sascalc/calculator/ausaxs/lib/libausaxs.${ext}
+    '';
+
+  meta = {
+    description = "Fitting and data analysis for small angle scattering data";
+    homepage = "https://www.sasview.org";
+    changelog = "https://github.com/SasView/sasview/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rprospero ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
new file mode 100644
index 000000000000..4cb0c4260e6c
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  blas,
+  lapack,
+  metis,
+  fixDarwinDylibNames,
+  gmp,
+  mpfr,
+  config,
+  enableCuda ? config.cudaSupport,
+  cudaPackages,
+  llvmPackages,
+}@inputs:
+
+let
+  stdenv = throw "Use effectiveStdenv instead";
+  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+in
+effectiveStdenv.mkDerivation rec {
+  pname = "suitesparse";
+  version = "5.13.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "DrTimothyAldenDavis";
+    repo = "SuiteSparse";
+    rev = "v${version}";
+    sha256 = "sha256-Anen1YtXsSPhk8DpA4JtADIz9m8oXFl9umlkb4iImf8=";
+  };
+
+  nativeBuildInputs =
+    lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+      fixDarwinDylibNames
+    ]
+    ++ lib.optionals enableCuda [
+      cudaPackages.cuda_nvcc
+    ];
+
+  # Use compatible indexing for lapack and blas used
+  buildInputs =
+    assert (blas.isILP64 == lapack.isILP64);
+    [
+      blas
+      lapack
+      metis
+      (lib.getLib gfortran.cc)
+      gmp
+      mpfr
+    ]
+    ++ lib.optionals effectiveStdenv.cc.isClang [
+      llvmPackages.openmp
+    ]
+    ++ lib.optionals enableCuda [
+      cudaPackages.cuda_cudart
+      cudaPackages.cuda_cccl
+      cudaPackages.libcublas
+    ];
+
+  preConfigure = ''
+    # Mongoose and GraphBLAS are packaged separately
+    sed -i "Makefile" -e '/GraphBLAS\|Mongoose/d'
+  '';
+
+  makeFlags = [
+    "INSTALL=${placeholder "out"}"
+    "INSTALL_INCLUDE=${placeholder "dev"}/include"
+    "JOBS=$(NIX_BUILD_CORES)"
+    "MY_METIS_LIB=-lmetis"
+  ]
+  ++ lib.optionals blas.isILP64 [
+    "CFLAGS=-DBLAS64"
+  ]
+  ++ lib.optionals enableCuda [
+    "CUDA_PATH=${lib.getBin cudaPackages.cuda_nvcc}"
+    "CUDART_LIB=${lib.getLib cudaPackages.cuda_cudart}/lib/libcudart.so"
+    "CUBLAS_LIB=${lib.getLib cudaPackages.libcublas}/lib/libcublas.so"
+  ]
+  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+    # Unless these are set, the build will attempt to use `Accelerate` on darwin, see:
+    # https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/SuiteSparse_config/SuiteSparse_config.mk#L368
+    "BLAS=-lblas"
+    "LAPACK=-llapack"
+  ];
+
+  env = {
+    # in GCC14 these two warnings were promoted to error
+    # let's make them warnings again to fix the build failure
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types";
+  }
+  // lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
+    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
+    # update the install names of the output dylibs.
+    NIX_LDFLAGS = "-headerpad_max_install_names";
+  };
+
+  buildFlags = [
+    # Build individual shared libraries, not demos
+    "library"
+  ];
+
+  meta = {
+    homepage = "http://faculty.cse.tamu.edu/davis/suitesparse.html";
+    description = "Suite of sparse matrix algorithms";
+    license = with lib.licenses; [
+      bsd2
+      gpl2Plus
+      lgpl21Plus
+    ];
+    maintainers = with lib.maintainers; [ ttuegel ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/by-name/tw/twilight/package.nix b/pkgs/by-name/tw/twilight/package.nix
new file mode 100644
index 000000000000..37ea60c03057
--- /dev/null
+++ b/pkgs/by-name/tw/twilight/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libGL,
+  libGLU,
+  libglut,
+  libx11,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "twilight";
+  version = "unstable-2018-04-19";
+
+  src = fetchFromGitHub {
+    owner = "tweakoz";
+    repo = "twilight";
+    rev = "43f21d15c2a8923c9d707bdf3789f480bfd4b36d";
+    sha256 = "0mmmi4jj8yd8wnah6kx5na782sjycszgzim33dfalr0ph361m4pz";
+  };
+
+  buildInputs = [
+    libGL
+    libGLU
+    libglut
+    libx11
+  ];
+
+  installPhase = ''
+    install -Dm755 twilight $out/bin/twilight
+  '';
+
+  meta = {
+    description = "Redo of IRIX twilight backdrop in old school OpenGL";
+    homepage = src.meta.homepage;
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+    mainProgram = "twilight";
+  };
+}
diff --git a/pkgs/development/libraries/jkqtplotter/default.nix b/pkgs/development/libraries/jkqtplotter/default.nix
deleted file mode 100644
index 5a9d3440c2a4..000000000000
--- a/pkgs/development/libraries/jkqtplotter/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jkqtplotter";
-  version = "5.0.0-unstable-2025-12-26";
-
-  src = fetchFromGitHub {
-    owner = "jkriege2";
-    repo = "JKQtPlotter";
-    rev = "ff89c53057ab15ac6dd7b9ebfd6713cef0ce9676";
-    hash = "sha256-rx1TWDAXHFo+LgylfkPqWIiHAJ9FKsQ4s9QSFHiBHC8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qttools
-  ];
-
-  meta = {
-    description = "Qt plotting framework";
-    maintainers = [ lib.maintainers.sheepforce ];
-    homepage = "https://github.com/jkriege2/JKQtPlotter";
-    license = lib.licenses.lgpl21Plus;
-  };
-})
diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
deleted file mode 100644
index 64c6ef1defee..000000000000
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  expat,
-  yaml-cpp,
-  pystring,
-  imath,
-  minizip-ng,
-  zlib,
-  # Only required on Linux
-  glew,
-  libglut,
-  # Python bindings
-  pythonBindings ? true, # Python bindings
-  python3Packages,
-  # Build apps
-  buildApps ? true, # Utility applications
-  lcms2,
-  openexr,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "opencolorio";
-  version = "2.5.1";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "OpenColorIO";
-    rev = "v${version}";
-    hash = "sha256-iI32dnGZdizLBOs7IQtmLUYMPWxadvWNeqZjy49AWb0=";
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # these tests don't like being run headless on darwin. no builtin
-    # way of skipping tests so this is what we're reduced to.
-    substituteInPlace tests/cpu/Config_tests.cpp \
-      --replace-fail 'OCIO_ADD_TEST(Config, virtual_display)' 'static void _skip_virtual_display()' \
-      --replace-fail 'OCIO_ADD_TEST(Config, virtual_display_with_active_displays)' 'static void _skip_virtual_display_with_active_displays()'
-
-    # can't just use /tmp like that on macos
-    substituteInPlace tests/cpu/UnitTestUtils.cpp \
-      --replace-fail '"/tmp"' '"'"$(mktemp -d)"'"'
-  '';
-
-  nativeBuildInputs = [ cmake ] ++ lib.optionals pythonBindings [ python3Packages.python ];
-  buildInputs = [
-    expat
-    yaml-cpp
-    pystring
-    imath
-    minizip-ng
-    zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    glew
-    libglut
-  ]
-  ++ lib.optionals pythonBindings [
-    python3Packages.python
-    python3Packages.pybind11
-  ]
-  ++ lib.optionals buildApps [
-    lcms2
-    openexr
-  ];
-
-  # Gcc blindly tries to optimize all float operations instead of just marked ones.
-  # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122304
-  env.CXXFLAGS = "-ffp-contract=on";
-  cmakeFlags = [
-    "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
-    "-DOCIO_USE_SSE2NEON=OFF"
-    # GPU test fails with: libglut (GPU tests): failed to open display ''
-    "-DOCIO_BUILD_GPU_TESTS=OFF"
-    "-Dminizip-ng_INCLUDE_DIR=${minizip-ng}/include/minizip-ng"
-  ]
-  ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
-  ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
-
-  # precision issues on non-x86
-  doCheck = stdenv.hostPlatform.isx86_64;
-  # Tends to fail otherwise.
-  enableParallelChecking = false;
-
-  meta = {
-    homepage = "https://opencolorio.org";
-    description = "Color management framework for visual effects and animation";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.rytone ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
deleted file mode 100644
index 4cb0c4260e6c..000000000000
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gfortran,
-  blas,
-  lapack,
-  metis,
-  fixDarwinDylibNames,
-  gmp,
-  mpfr,
-  config,
-  enableCuda ? config.cudaSupport,
-  cudaPackages,
-  llvmPackages,
-}@inputs:
-
-let
-  stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
-in
-effectiveStdenv.mkDerivation rec {
-  pname = "suitesparse";
-  version = "5.13.0";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "DrTimothyAldenDavis";
-    repo = "SuiteSparse";
-    rev = "v${version}";
-    sha256 = "sha256-Anen1YtXsSPhk8DpA4JtADIz9m8oXFl9umlkb4iImf8=";
-  };
-
-  nativeBuildInputs =
-    lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-      fixDarwinDylibNames
-    ]
-    ++ lib.optionals enableCuda [
-      cudaPackages.cuda_nvcc
-    ];
-
-  # Use compatible indexing for lapack and blas used
-  buildInputs =
-    assert (blas.isILP64 == lapack.isILP64);
-    [
-      blas
-      lapack
-      metis
-      (lib.getLib gfortran.cc)
-      gmp
-      mpfr
-    ]
-    ++ lib.optionals effectiveStdenv.cc.isClang [
-      llvmPackages.openmp
-    ]
-    ++ lib.optionals enableCuda [
-      cudaPackages.cuda_cudart
-      cudaPackages.cuda_cccl
-      cudaPackages.libcublas
-    ];
-
-  preConfigure = ''
-    # Mongoose and GraphBLAS are packaged separately
-    sed -i "Makefile" -e '/GraphBLAS\|Mongoose/d'
-  '';
-
-  makeFlags = [
-    "INSTALL=${placeholder "out"}"
-    "INSTALL_INCLUDE=${placeholder "dev"}/include"
-    "JOBS=$(NIX_BUILD_CORES)"
-    "MY_METIS_LIB=-lmetis"
-  ]
-  ++ lib.optionals blas.isILP64 [
-    "CFLAGS=-DBLAS64"
-  ]
-  ++ lib.optionals enableCuda [
-    "CUDA_PATH=${lib.getBin cudaPackages.cuda_nvcc}"
-    "CUDART_LIB=${lib.getLib cudaPackages.cuda_cudart}/lib/libcudart.so"
-    "CUBLAS_LIB=${lib.getLib cudaPackages.libcublas}/lib/libcublas.so"
-  ]
-  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-    # Unless these are set, the build will attempt to use `Accelerate` on darwin, see:
-    # https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/SuiteSparse_config/SuiteSparse_config.mk#L368
-    "BLAS=-lblas"
-    "LAPACK=-llapack"
-  ];
-
-  env = {
-    # in GCC14 these two warnings were promoted to error
-    # let's make them warnings again to fix the build failure
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types";
-  }
-  // lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
-    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
-    # update the install names of the output dylibs.
-    NIX_LDFLAGS = "-headerpad_max_install_names";
-  };
-
-  buildFlags = [
-    # Build individual shared libraries, not demos
-    "library"
-  ];
-
-  meta = {
-    homepage = "http://faculty.cse.tamu.edu/davis/suitesparse.html";
-    description = "Suite of sparse matrix algorithms";
-    license = with lib.licenses; [
-      bsd2
-      gpl2Plus
-      lgpl21Plus
-    ];
-    maintainers = with lib.maintainers; [ ttuegel ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
deleted file mode 100644
index 3b64b09d4dbb..000000000000
--- a/pkgs/development/tools/minizinc/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  callPackage,
-  jq,
-  cmake,
-  flex,
-  bison,
-  gecode,
-  mpfr,
-  cbc,
-  zlib,
-}:
-
-let
-  gecode_6_3_0 = gecode.overrideAttrs (_: {
-    version = "6.3.0";
-    src = fetchFromGitHub {
-      owner = "gecode";
-      repo = "gecode";
-      rev = "f7f0d7c273d6844698f01cec8229ebe0b66a016a";
-      hash = "sha256-skf2JEtNkRqEwfHb44WjDGedSygxVuqUixskTozi/5k=";
-    };
-    patches = [ ];
-  });
-in
-let
-  gecode = gecode_6_3_0;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "minizinc";
-  version = "2.9.3";
-
-  src = fetchFromGitHub {
-    owner = "MiniZinc";
-    repo = "libminizinc";
-    rev = finalAttrs.version;
-    sha256 = "sha256-eu2yNRESypXWCn8INTjGwwRXTWdGYvah/hc2iqFKQmw=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    cmake
-    flex
-    jq
-  ];
-
-  buildInputs = [
-    gecode
-    mpfr
-    cbc
-    zlib
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/minizinc/solvers/
-    jq \
-      '.version = "${gecode.version}"
-       | .mznlib = "${gecode}/share/minizinc/gecode/"
-       | .executable = "${gecode}/bin/fzn-gecode"' \
-       ${./gecode.msc} \
-       >$out/share/minizinc/solvers/gecode.msc
-  '';
-
-  passthru.tests = {
-    simple = callPackage ./simple-test { };
-  };
-
-  meta = {
-    homepage = "https://www.minizinc.org/";
-    description = "Medium-level constraint modelling language";
-    longDescription = ''
-      MiniZinc is a medium-level constraint modelling
-      language. It is high-level enough to express most
-      constraint problems easily, but low-level enough
-      that it can be mapped onto existing solvers easily and consistently.
-      It is a subset of the higher-level language Zinc.
-    '';
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/development/tools/minizinc/gecode.msc b/pkgs/development/tools/minizinc/gecode.msc
deleted file mode 100644
index fc0b4a204689..000000000000
--- a/pkgs/development/tools/minizinc/gecode.msc
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-    "id": "org.gecode.gecode",
-    "name": "Gecode",
-    "description": "Gecode FlatZinc executable",
-    "version": "VERSION-WILL-BE-REPLACED-BY-JQ",
-    "mznlib": "MZNLIB-WILL-BE-REPLACED-BY-JQ",
-    "executable": "FZN_GECODE-WILL-BE-REPLACED-BY-JQ",
-    "tags": ["cp","int", "float", "set", "restart"],
-    "stdFlags": ["-a","-f","-n","-p","-r","-s","-t"],
-    "supportsMzn": false,
-    "supportsFzn": true,
-    "needsSolns2Out": true,
-    "needsMznExecutable": false,
-    "needsStdlibDir": false,
-    "isGUIApplication": false
-}
diff --git a/pkgs/development/tools/minizinc/simple-test/aust.mzn b/pkgs/development/tools/minizinc/simple-test/aust.mzn
deleted file mode 100644
index 73d6dbfb7daa..000000000000
--- a/pkgs/development/tools/minizinc/simple-test/aust.mzn
+++ /dev/null
@@ -1,20 +0,0 @@
-% Taken from https://www.minizinc.org/doc-2.7.3/en/modelling.html
-int: nc = 3;
-
-var 1..nc: wa;   var 1..nc: nt;  var 1..nc: sa;   var 1..nc: q;
-var 1..nc: nsw;  var 1..nc: v;   var 1..nc: t;
-
-constraint wa != nt;
-constraint wa != sa;
-constraint nt != sa;
-constraint nt != q;
-constraint sa != q;
-constraint sa != nsw;
-constraint sa != v;
-constraint q != nsw;
-constraint nsw != v;
-solve satisfy;
-
-output ["wa=\(wa)\t nt=\(nt)\t sa=\(sa)\n",
-        "q=\(q)\t nsw=\(nsw)\t v=\(v)\n",
-         "t=", show(t),  "\n"];
diff --git a/pkgs/development/tools/minizinc/simple-test/default.nix b/pkgs/development/tools/minizinc/simple-test/default.nix
deleted file mode 100644
index 377b61be3756..000000000000
--- a/pkgs/development/tools/minizinc/simple-test/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# These tests show that the minizinc build is capable of running the
-# examples in the official tutorial:
-# https://www.minizinc.org/doc-2.7.3/en/modelling.html
-
-{ stdenv, minizinc }:
-
-stdenv.mkDerivation {
-  name = "minizinc-simple-test";
-
-  nativeBuildInputs = [ minizinc ];
-
-  dontInstall = true;
-
-  buildCommand = ''
-    mkdir -p $out
-    minizinc --solver gecode ${./aust.mzn} | tee $out/aust.log
-    minizinc --solver gecode ${./nqueens.mzn} | tee $out/nqueens.log
-    minizinc --solver cbc ${./loan.mzn} ${./loan1.dzn} | tee $out/loan.log
-  '';
-
-  meta.timeout = 10;
-}
diff --git a/pkgs/development/tools/minizinc/simple-test/loan.mzn b/pkgs/development/tools/minizinc/simple-test/loan.mzn
deleted file mode 100644
index b3c1b735847e..000000000000
--- a/pkgs/development/tools/minizinc/simple-test/loan.mzn
+++ /dev/null
@@ -1,24 +0,0 @@
-% Taken from https://www.minizinc.org/doc-2.7.3/en/modelling.html
-% variables
-var float: R;        % quarterly repayment
-var float: P;        % principal initially borrowed
-var 0.0 .. 10.0: I;  % interest rate (per quarter)
-
-% intermediate variables
-var float: B1; % balance after one quarter
-var float: B2; % balance after two quarters
-var float: B3; % balance after three quarters
-var float: B4; % balance owing at end
-
-constraint B1 = P * (1.0 + I) - R;
-constraint B2 = B1 * (1.0 + I) - R;
-constraint B3 = B2 * (1.0 + I) - R;
-constraint B4 = B3 * (1.0 + I) - R;
-
-solve satisfy;
-
-output [
- "Borrowing ", show_float(0, 2, P), " at ", show(I*100.0),
- "% interest, and repaying ", show_float(0, 2, R),
-  "\nper quarter for 1 year leaves ", show_float(0, 2, B4), " owing\n"
-];
diff --git a/pkgs/development/tools/minizinc/simple-test/loan1.dzn b/pkgs/development/tools/minizinc/simple-test/loan1.dzn
deleted file mode 100644
index d5fd9dad2e95..000000000000
--- a/pkgs/development/tools/minizinc/simple-test/loan1.dzn
+++ /dev/null
@@ -1,3 +0,0 @@
-I = 0.04;
-P = 1000.0;
-R = 260.0;
diff --git a/pkgs/development/tools/minizinc/simple-test/nqueens.mzn b/pkgs/development/tools/minizinc/simple-test/nqueens.mzn
deleted file mode 100644
index 684702dec11a..000000000000
--- a/pkgs/development/tools/minizinc/simple-test/nqueens.mzn
+++ /dev/null
@@ -1,9 +0,0 @@
-int: n = 8; % The number of queens.
-
-array [1..n] of var 1..n: q;
-
-include "alldifferent.mzn";
-
-constraint alldifferent(q);
-constraint alldifferent(i in 1..n)(q[i] + i);
-constraint alldifferent(i in 1..n)(q[i] - i);
diff --git a/pkgs/tools/graphics/twilight/default.nix b/pkgs/tools/graphics/twilight/default.nix
deleted file mode 100644
index 37ea60c03057..000000000000
--- a/pkgs/tools/graphics/twilight/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libGL,
-  libGLU,
-  libglut,
-  libx11,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "twilight";
-  version = "unstable-2018-04-19";
-
-  src = fetchFromGitHub {
-    owner = "tweakoz";
-    repo = "twilight";
-    rev = "43f21d15c2a8923c9d707bdf3789f480bfd4b36d";
-    sha256 = "0mmmi4jj8yd8wnah6kx5na782sjycszgzim33dfalr0ph361m4pz";
-  };
-
-  buildInputs = [
-    libGL
-    libGLU
-    libglut
-    libx11
-  ];
-
-  installPhase = ''
-    install -Dm755 twilight $out/bin/twilight
-  '';
-
-  meta = {
-    description = "Redo of IRIX twilight backdrop in old school OpenGL";
-    homepage = src.meta.homepage;
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "twilight";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4240a5f43969..bdb06962497a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2575,8 +2575,6 @@ with pkgs;
 
   jl = haskellPackages.jl;
 
-  jkqtplotter = callPackage ../development/libraries/jkqtplotter { };
-
   jpylyzer = with python3Packages; toPythonApplication jpylyzer;
 
   jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
@@ -3249,8 +3247,6 @@ with pkgs;
 
   safety-cli = with python3.pkgs; toPythonApplication safety;
 
-  sasview = callPackage ../applications/science/misc/sasview { };
-
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
 
   semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
@@ -3390,8 +3386,6 @@ with pkgs;
 
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
 
-  twilight = callPackage ../tools/graphics/twilight { };
-
   twitch-chat-downloader =
     python3Packages.callPackage ../applications/misc/twitch-chat-downloader
       { };
@@ -5694,8 +5688,6 @@ with pkgs;
       })
     );
 
-  minizinc = callPackage ../development/tools/minizinc { };
-
   mkdocs = with python3Packages; toPythonApplication mkdocs;
 
   mold = wrapBintoolsWith {
@@ -6450,8 +6442,6 @@ with pkgs;
     x11Support = false;
   };
 
-  imlibsetroot = callPackage ../applications/graphics/imlibsetroot { };
-
   indilib = callPackage ../development/libraries/science/astronomy/indilib { };
   indi-3rdparty = recurseIntoAttrs (
     callPackages ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { }
@@ -6963,8 +6953,6 @@ with pkgs;
   openexr = callPackage ../development/libraries/openexr/3.nix { };
   openexr_2 = callPackage ../development/libraries/openexr/2.nix { };
 
-  opencolorio = callPackage ../development/libraries/opencolorio { };
-
   openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
@@ -11263,8 +11251,6 @@ with pkgs;
     lapack = lapack-ilp64;
   };
 
-  suitesparse = callPackage ../development/libraries/science/math/suitesparse { };
-
   trilinos-mpi = trilinos.override { withMPI = true; };
 
   wolfram-engine = libsForQt5.callPackage ../applications/science/math/wolfram-engine { };
