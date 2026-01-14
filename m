From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] python3Packages.pyqtwebengine: drop
Date: Wed, 14 Jan 2026 23:21:34 +0000
Message-ID: <480196.patch.0dcbfd038c9a@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/0dcbfd038c9a0f699b54d7f551c7895d05663ce5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtwebengine/default.nix  | 112 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   4 -
 3 files changed, 1 insertion(+), 116 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyqtwebengine/default.nix

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
deleted file mode 100644
index 295f8d3ad991..000000000000
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  setuptools,
-  stdenv,
-  fetchPypi,
-  pkg-config,
-  libsForQt5,
-  darwin,
-  buildPythonPackage,
-  python,
-  isPy27,
-  pyqt5,
-  sip,
-  pyqt-builder,
-  mesa,
-}:
-
-let
-  inherit (darwin) autoSignDarwinBinariesHook;
-in
-buildPythonPackage (
-  rec {
-    pname = "pyqtwebengine";
-    version = "5.15.7";
-    pyproject = true;
-
-    disabled = isPy27;
-
-    src = fetchPypi {
-      pname = "PyQtWebEngine";
-      inherit version;
-      hash = "sha256-8SGsbkovlqwolhm8/Df2Tmg2LySjRlU/XWxC76Qiik0=";
-    };
-
-    postPatch = ''
-      substituteInPlace pyproject.toml \
-        --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt5}/${python.sitePackages}/PyQt5/bindings\"]"
-    '';
-
-    outputs = [
-      "out"
-      "dev"
-    ];
-
-    nativeBuildInputs = [
-      pkg-config
-      libsForQt5.qmake
-      libsForQt5.wrapQtAppsHook
-    ]
-    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ sip ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      python.pythonOnBuildForHost.pkgs.sip
-    ]
-    ++ [
-      libsForQt5.qtbase
-      libsForQt5.qtsvg
-      libsForQt5.qtwebengine
-      pyqt-builder
-      setuptools
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ libsForQt5.qtdeclarative ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      autoSignDarwinBinariesHook
-    ];
-
-    buildInputs = [
-      sip
-      libsForQt5.qtbase
-      libsForQt5.qtsvg
-      libsForQt5.qtwebengine
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      libsForQt5.qtwebchannel
-      libsForQt5.qtdeclarative
-    ];
-
-    propagatedBuildInputs = [ pyqt5 ];
-
-    dontWrapQtApps = true;
-
-    # Avoid running qmake, which is in nativeBuildInputs
-    dontConfigure = true;
-
-    # Checked using pythonImportsCheck
-    doCheck = false;
-
-    pythonImportsCheck = [
-      "PyQt5.QtWebEngine"
-      "PyQt5.QtWebEngineWidgets"
-    ];
-
-    enableParallelBuilding = true;
-
-    passthru = {
-      inherit (libsForQt5) wrapQtAppsHook;
-    };
-
-    meta = {
-      description = "Python bindings for Qt5";
-      homepage = "http://www.riverbankcomputing.co.uk";
-      license = lib.licenses.gpl3;
-      hydraPlatforms = lib.lists.intersectLists libsForQt5.qtwebengine.meta.platforms mesa.meta.platforms;
-    };
-  }
-  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-    # TODO: figure out why the env hooks aren't adding these inclusions automatically
-    env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-      "-I${lib.getDev libsForQt5.qtbase}/include/QtPrintSupport/"
-      "-I${lib.getDev libsForQt5.qtwebchannel}/include/QtWebChannel/"
-    ];
-  }
-)
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2b9ccd75a3c4..51ad92ac4720 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -435,6 +435,7 @@ mapAliases {
   pyqt5_sip = throw "'pyqt5_sip' has been renamed to/replaced by 'pyqt5-sip'"; # Converted to throw 2025-10-29
   pyqt5_with_qtmultimedia = throw "'pyqt5_with_qtmultimedia' has been renamed to/replaced by 'pyqt5-multimedia'"; # Converted to throw 2025-10-29
   pyqt5_with_qtwebkit = throw "'pyqt5_with_qtwebkit' has been renamed to/replaced by 'pyqt5-webkit'"; # Converted to throw 2025-10-29
+  pyqtwebengine = "'pyqtwebengine' has been removed as it depended on the removed qt5 webengine"; # Added 2026-02-10
   pyramid_beaker = throw "'pyramid_beaker' has been renamed to/replaced by 'pyramid-beaker'"; # Converted to throw 2025-10-29
   pyramid_chameleon = throw "'pyramid_chameleon' has been renamed to/replaced by 'pyramid-chameleon'"; # Converted to throw 2025-10-29
   pyramid_exclog = throw "'pyramid_exclog' has been renamed to/replaced by 'pyramid-exclog'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66a1c21a6ad2..4e7d0bb7d0b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14777,10 +14777,6 @@ self: super: with self; {
 
   pyqtgraph = callPackage ../development/python-modules/pyqtgraph { };
 
-  pyqtwebengine = callPackage ../development/python-modules/pyqtwebengine {
-    inherit (pkgs) mesa;
-  };
-
   pyquaternion = callPackage ../development/python-modules/pyquaternion { };
 
   pyquery = callPackage ../development/python-modules/pyquery { };
