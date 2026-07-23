From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{qscintilla and pyqt6-qscintilla}: update attribute name and pname to match python metadata
Date: Thu, 23 Jul 2026 18:29:54 +0000
Message-ID: <544955.patch.9b1877f8949d@nixpkgs.nixlore.dev>
In-Reply-To: <544955@nixpkgs.nixlore.dev>
References: <544955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544955/commits/9b1877f8949d01b0f719665fef86b7dce5aef2a9
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pname to satisfy pythonMetadataCheckHook .

Update following packages with the new package name:

- qgis: fix qscintilla python package name
- qgis-ltr: fix qscintilla python package name
- tortoisehq: update qscintilla python package name
---
 .../gis/qgis/set-pyqt-package-dirs-ltr.patch         |  4 ++--
 .../gis/qgis/set-pyqt6-package-dirs.patch            |  4 ++--
 pkgs/applications/gis/qgis/unwrapped-ltr.nix         |  4 ++--
 pkgs/applications/gis/qgis/unwrapped.nix             |  4 ++--
 pkgs/by-name/to/tortoisehg/package.nix               |  2 +-
 .../python-modules/qscintilla/default.nix            |  4 +++-
 pkgs/top-level/python-aliases.nix                    |  2 ++
 pkgs/top-level/python-packages.nix                   | 12 +++++-------
 8 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/gis/qgis/set-pyqt-package-dirs-ltr.patch b/pkgs/applications/gis/qgis/set-pyqt-package-dirs-ltr.patch
index a1771d9f03d3..6f0244c0e50f 100644
--- a/pkgs/applications/gis/qgis/set-pyqt-package-dirs-ltr.patch
+++ b/pkgs/applications/gis/qgis/set-pyqt-package-dirs-ltr.patch
@@ -7,7 +7,7 @@ index b51fd0075e..87ee317e05 100644
      # SIP >= 5.0 path
  
 -    FILE(GLOB _pyqt5_metadata "${Python_SITEARCH}/PyQt5-*.dist-info/METADATA")
-+    FILE(GLOB _pyqt5_metadata "@pyQt5PackageDir@/PyQt5-*.dist-info/METADATA")
++    FILE(GLOB _pyqt5_metadata "@pyQt5PackageDir@/[Pp]y[Qq]t5-*.dist-info/METADATA")
      IF(_pyqt5_metadata)
        FILE(READ ${_pyqt5_metadata} _pyqt5_metadata_contents)
        STRING(REGEX REPLACE ".*\nVersion: ([^\n]+).*$" "\\1" PYQT5_VERSION_STR ${_pyqt5_metadata_contents})
@@ -21,7 +21,7 @@ index 69e41c1fe9..5456c3d59b 100644
      # SIP >= 5.0 path
  
 -    FILE(GLOB _qsci_metadata "${Python_SITEARCH}/QScintilla*.dist-info/METADATA")
-+    FILE(GLOB _qsci_metadata "@qsciPackageDir@/QScintilla*.dist-info/METADATA")
++    FILE(GLOB _qsci_metadata "@qsciPackageDir@/[Qq][Ss]cintilla*.dist-info/METADATA")
      IF(_qsci_metadata)
        FILE(READ ${_qsci_metadata} _qsci_metadata_contents)
        STRING(REGEX REPLACE ".*\nVersion: ([^\n]+).*$" "\\1" QSCI_MOD_VERSION_STR ${_qsci_metadata_contents})
diff --git a/pkgs/applications/gis/qgis/set-pyqt6-package-dirs.patch b/pkgs/applications/gis/qgis/set-pyqt6-package-dirs.patch
index e2488af7c1f1..8805ac72d3ae 100644
--- a/pkgs/applications/gis/qgis/set-pyqt6-package-dirs.patch
+++ b/pkgs/applications/gis/qgis/set-pyqt6-package-dirs.patch
@@ -7,7 +7,7 @@ index a938417a03f..b3a2d3cf091 100644
      # SIP >= 5.0 path
 
 -    FILE(GLOB _pyqt6_metadata "${Python_SITEARCH}/PyQt6-*.dist-info/METADATA")
-+    FILE(GLOB _pyqt6_metadata "@pyQt6PackageDir@/PyQt6-*.dist-info/METADATA")
++    FILE(GLOB _pyqt6_metadata "@pyQt6PackageDir@/[Pp]y[Qq]t6-*.dist-info/METADATA")
      IF(_pyqt6_metadata)
        FILE(READ ${_pyqt6_metadata} _pyqt6_metadata_contents)
        STRING(REGEX REPLACE ".*\nVersion: ([^\n]+).*$" "\\1" PYQT6_VERSION_STR ${_pyqt6_metadata_contents})
@@ -21,7 +21,7 @@ index f6a06ebd5b4..ca502d60fbd 100644
      # SIP >= 5.0 path
 
 -    FILE(GLOB _qsci_metadata "${Python_SITEARCH}/QScintilla*.dist-info/METADATA")
-+    FILE(GLOB _qsci_metadata "@qsciPackageDir@/QScintilla*.dist-info/METADATA")
++    FILE(GLOB _qsci_metadata "@qsciPackageDir@/[Pp]y[Qq]t6[_-][Qq]scintilla*.dist-info/METADATA")
      IF(_qsci_metadata)
        FILE(READ ${_qsci_metadata} _qsci_metadata_contents)
        STRING(REGEX REPLACE ".*\nVersion: ([^\n]+).*$" "\\1" QSCI_MOD_VERSION_STR ${_qsci_metadata_contents})
diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index 5096d3568716..8473fc68145d 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -76,7 +76,7 @@ let
     python-dateutil
     pytz
     pyyaml
-    qscintilla-qt5
+    py.pkgs.qscintilla # avoid confusion with C++ qscintilla
     requests
     setuptools
     sip
@@ -154,7 +154,7 @@ mkDerivation rec {
   patches = [
     (replaceVars ./set-pyqt-package-dirs-ltr.patch {
       pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
-      qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
+      qsciPackageDir = "${py.pkgs.qscintilla}/${py.pkgs.python.sitePackages}";
     })
     (replaceVars ./spatialite-path.patch {
       spatialiteLib = "${libspatialite}/lib/mod_spatialite.so";
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 5178a6288af7..82baf6af3594 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -78,7 +78,7 @@ let
     python-dateutil
     pytz
     pyyaml
-    qscintilla-qt6
+    pyqt6-qscintilla
     requests
     setuptools
     sip
@@ -163,7 +163,7 @@ stdenv.mkDerivation rec {
   patches = [
     (replaceVars ./set-pyqt6-package-dirs.patch {
       pyQt6PackageDir = "${py.pkgs.pyqt6}/${py.pkgs.python.sitePackages}";
-      qsciPackageDir = "${py.pkgs.qscintilla-qt6}/${py.pkgs.python.sitePackages}";
+      qsciPackageDir = "${py.pkgs.pyqt6-qscintilla}/${py.pkgs.python.sitePackages}";
     })
     (replaceVars ./spatialite-path.patch {
       spatialiteLib = "${libspatialite}/lib/mod_spatialite${stdenv.hostPlatform.extensions.sharedLibrary}";
diff --git a/pkgs/by-name/to/tortoisehg/package.nix b/pkgs/by-name/to/tortoisehg/package.nix
index 23781b426af6..2f1b41657ca5 100644
--- a/pkgs/by-name/to/tortoisehg/package.nix
+++ b/pkgs/by-name/to/tortoisehg/package.nix
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication {
   dependencies = with python3Packages; [
     mercurial
     # The one from python3Packages
-    qscintilla-qt5
+    qscintilla
     iniparse
   ];
 
diff --git a/pkgs/development/python-modules/qscintilla/default.nix b/pkgs/development/python-modules/qscintilla/default.nix
index 28f7608e2998..4e757881f66a 100644
--- a/pkgs/development/python-modules/qscintilla/default.nix
+++ b/pkgs/development/python-modules/qscintilla/default.nix
@@ -21,7 +21,9 @@ let
     ;
 in
 pythonPackages.buildPythonPackage {
-  pname = "qscintilla-qt${qtVersion}";
+  # Matches the `name` declared in Python/pyproject-qt${qtVersion}.toml upstream,
+  # which is inconsistent between Qt5 ("QScintilla") and Qt6 ("PyQt6-QScintilla").
+  pname = if qtVersion == "5" then "qscintilla" else "pyqt${qtVersion}-qscintilla";
   version = qscintilla.version;
   src = qscintilla.src;
   pyproject = true;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 26fba2adfa2c..53ba433dd44b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -574,6 +574,8 @@ mapAliases {
   qiskit-ignis = throw "qiskit-ignis has been removed, since it was deprecated upstream"; # added 2025-09-13
   qiskit-terra = throw "qiskit-terra has been removed, since it was deprecated upstream."; # added 2025-09-13
   qnap-qsw = throw "'qnap-qsw' has been replaced by 'aioqsw'"; # added 2025-12-17
+  qscintilla-qt5 = warnAlias "'qscintilla-qt5' has been renamed to 'qscintilla'" qscintilla; # added 2026-07-24
+  qscintilla-qt6 = warnAlias "'qscintilla-qt6' has been renamed to 'pyqt6-qscintilla'" pyqt6-qscintilla; # added 2026-07-24
   Quandl = throw "'Quandl' has been renamed to/replaced by 'quandl'"; # Converted to throw 2025-10-29
   querystring_parser = throw "'querystring_parser' has been renamed to/replaced by 'querystring-parser'"; # Converted to throw 2025-10-29
   radian = throw "radian has been promoted to a top-level attribute name: `pkgs.radian`"; # added 2025-05-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae521dc418d2..4dd2d5ba3860 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15506,6 +15506,10 @@ self: super: with self; {
     inherit (pkgs) mesa;
   };
 
+  pyqt6-qscintilla = pkgs.qt6Packages.callPackage ../development/python-modules/qscintilla {
+    pythonPackages = self;
+  };
+
   pyqt6-sip = callPackage ../development/python-modules/pyqt/pyqt6-sip.nix {
     inherit (pkgs) mesa;
   };
@@ -17248,13 +17252,7 @@ self: super: with self; {
 
   qreactor = callPackage ../development/python-modules/qreactor { };
 
-  qscintilla = self.qscintilla-qt5;
-
-  qscintilla-qt5 = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla {
-    pythonPackages = self;
-  };
-
-  qscintilla-qt6 = pkgs.qt6Packages.callPackage ../development/python-modules/qscintilla {
+  qscintilla = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla {
     pythonPackages = self;
   };
 
