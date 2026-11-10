From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] veusz: fix runtime
Date: Tue, 10 Nov 2026 19:44:16 +0000
Message-ID: <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
In-Reply-To: <586342@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342/commits/fce58299082a780ea173712f06029b556ee99307
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Install the .desktop item to ensure proper QT integration and general convenience.
- Fix pyqt5 -> pyqt6 typo.
- Add qt6.qtsvg for better dark-theme support.
- Transition to use SAMP from pyvo.
- Add optional dependencies: astropy, pyvo, iminuit, pyemf3.
- Add ghostscript to PATH.
---
 pkgs/by-name/ve/veusz/package.nix         | 71 ++++++++++++++++-------
 pkgs/by-name/ve/veusz/sip-pyproject.patch | 11 ++++
 pkgs/by-name/ve/veusz/use-pyvo-samp.patch | 19 ++++++
 3 files changed, 79 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/ve/veusz/sip-pyproject.patch
 create mode 100644 pkgs/by-name/ve/veusz/use-pyvo-samp.patch

diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
index 2eedf9ce4fce..bc6c163cffa3 100644
--- a/pkgs/by-name/ve/veusz/package.nix
+++ b/pkgs/by-name/ve/veusz/package.nix
@@ -1,30 +1,46 @@
 {
   lib,
+  fetchFromGitHub,
   python3Packages,
-  fetchPypi,
   qt6,
+  ghostscript,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "veusz";
   version = "4.2.1";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-+txG1MQWbZaVq322p4ZctzanPw+geEf9ilu5kGQI3Qk=";
+  src = fetchFromGitHub {
+    owner = "veusz";
+    repo = "veusz";
+    tag = "veusz-${finalAttrs.version}";
+    hash = "sha256-gQasdQuXLDDVEELY2ux2URu8888V8CIUwyXBcNnPmPE=";
   };
 
+  build-system = with python3Packages; [
+    setuptools
+    sip
+  ];
+
   nativeBuildInputs = [
-    python3Packages.sip
-    python3Packages.tomli
     qt6.qmake
     qt6.wrapQtAppsHook
   ];
 
   dontUseQmakeConfigure = true;
 
-  buildInputs = [ qt6.qtbase ];
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ghostscript ])
+  ];
 
   # veusz is a script and not an ELF-executable, so wrapQtAppsHook will not wrap
   # it automatically -> we have to do it explicitly
@@ -33,33 +49,43 @@ python3Packages.buildPythonApplication (finalAttrs: {
     wrapQtApp "$out/bin/veusz"
   '';
 
-  # vectorfield.vsz renders a PPM bitmap whose pixel values differ across Qt versions/platforms
-  patches = [ ./skip-vectorfield-test.patch ];
+  patches = [
+    # vectorfield.vsz renders a PPM bitmap whose pixel values differ across Qt versions/platforms
+    ./skip-vectorfield-test.patch
+    # https://github.com/veusz/veusz/pull/830
+    ./sip-pyproject.patch
+    # https://github.com/veusz/veusz/pull/830
+    ./use-pyvo-samp.patch
+  ];
 
   # pyqt_setuptools.py uses the platlib path from sysconfig, but NixOS doesn't
-  # really have a corresponding path, so patching the location of PyQt5 inplace
+  # really have a corresponding path, so patching the location of PyQt6 inplace
   postPatch = ''
     substituteInPlace pyqt_setuptools.py \
-      --replace-fail "get_path('platlib')" "'${python3Packages.pyqt5}/${python3Packages.python.sitePackages}'"
+      --replace-fail "get_path('platlib')" "'${python3Packages.pyqt6}/${python3Packages.python.sitePackages}'"
     patchShebangs tests/runselftest.py
   '';
 
-  # you can find these options at
-  # https://github.com/veusz/veusz/blob/53b99dffa999f2bc41fdc5335d7797ae857c761f/pyqtdistutils.py#L71
-  setupPyBuildFlags = [
-    # veusz tries to find a libinfix and fails without one
-    # but we simply don't need a libinfix, so set it to empty here
-    "--qt-libinfix="
-  ];
+  postInstall = ''
+    install -Dm644 support/veusz.desktop "$out/share/applications/veusz.desktop"
+    install -Dm444 icons/veusz.svg -t "$out/share/icons/hicolor/scalable/apps"
+    install -Dm444 support/veusz.xml -t "$out/share/mime/packages"
+    install -Dm444 support/veusz.appdata.xml "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml"
+    substituteInPlace "$out/share/metainfo/io.github.veusz.Veusz.metainfo.xml" \
+      --replace-fail '<launchable type="desktop-id">Veusz.desktop</launchable>' \
+      '<launchable type="desktop-id">veusz.desktop</launchable>'
+  '';
 
   dependencies = with python3Packages; [
     numpy
     pyqt6
-    # optional requirements:
+    # optional dependencies
     dbus-python
     h5py
-    # astropy -- fails to build on master
-    # optional TODO: add iminuit, pyemf and sampy
+    astropy
+    pyvo
+    iminuit
+    pyemf3
   ];
 
   installCheckPhase = ''
@@ -75,6 +101,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Scientific plotting and graphing program with a GUI";
     mainProgram = "veusz";
     homepage = "https://veusz.github.io/";
+    changelog = "https://github.com/veusz/veusz/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ laikq ];
diff --git a/pkgs/by-name/ve/veusz/sip-pyproject.patch b/pkgs/by-name/ve/veusz/sip-pyproject.patch
new file mode 100644
index 000000000000..c4af437b4e89
--- /dev/null
+++ b/pkgs/by-name/ve/veusz/sip-pyproject.patch
@@ -0,0 +1,11 @@
+--- a/pyqt_setuptools.py
++++ b/pyqt_setuptools.py
+@@ -267,7 +267,7 @@ class sip_build_ext(build_ext):
+ requires=["sip >= 6.8, <7"]
+ build-backend="sipbuild.api"
+
+-[tool.sip.metadata]
++[project]
+ name="{modulename}"
+
+ [tool.sip.project]
diff --git a/pkgs/by-name/ve/veusz/use-pyvo-samp.patch b/pkgs/by-name/ve/veusz/use-pyvo-samp.patch
new file mode 100644
index 000000000000..f9b63be95f00
--- /dev/null
+++ b/pkgs/by-name/ve/veusz/use-pyvo-samp.patch
@@ -0,0 +1,19 @@
+--- a/veusz/utils/vzsamp.py
++++ b/veusz/utils/vzsamp.py
+@@ -28,10 +28,13 @@ sampcl = None
+
+ try:
+     try:
+-        # astropy 2.0+
+-        from astropy import samp
++        from pyvo import samp
+     except ImportError:
+-        from astropy.io import samp
++        try:
++            # astropy 2.0+
++            from astropy import samp
++        except ImportError:
++            from astropy.io import samp
+
+ except ImportError:
+     def setup():
