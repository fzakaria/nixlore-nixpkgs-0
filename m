From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qcad: migrate to by-name
Date: Wed, 11 Feb 2026 04:50:37 +0000
Message-ID: <489318.patch.03b1e9e83df4@nixpkgs.nixlore.dev>
In-Reply-To: <489318@nixpkgs.nixlore.dev>
References: <489318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489318/commits/03b1e9e83df453927e6ce31ba9e8b5ecf1d57541
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/qcad/application-dir.patch           |  35 -----
 pkgs/applications/misc/qcad/default.nix       | 139 ------------------
 pkgs/by-name/qc/qcad/application-dir.patch    |  35 +++++
 pkgs/by-name/qc/qcad/package.nix              | 132 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 167 insertions(+), 176 deletions(-)
 delete mode 100644 pkgs/applications/misc/qcad/application-dir.patch
 delete mode 100644 pkgs/applications/misc/qcad/default.nix
 create mode 100644 pkgs/by-name/qc/qcad/application-dir.patch
 create mode 100644 pkgs/by-name/qc/qcad/package.nix

diff --git a/pkgs/applications/misc/qcad/application-dir.patch b/pkgs/applications/misc/qcad/application-dir.patch
deleted file mode 100644
index 84782e1e7178..000000000000
--- a/pkgs/applications/misc/qcad/application-dir.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/src/core/RS.cpp b/src/core/RS.cpp
-index d8a135d6f..659795dbb 100644
---- a/src/core/RS.cpp
-+++ b/src/core/RS.cpp
-@@ -151,7 +151,7 @@ QStringList RS::getDirectoryList(const QString& subDirectory) {
-     dirList.append(appDir + "/../../../" + subDirectory);
-     dirList.append(QDir::currentPath() + "/" + subDirectory);
- #else
--    dirList.append(appDir + "/" + subDirectory);
-+    dirList.append(appDir + "/../lib/" + subDirectory);
- #endif
- 
-     /*
-diff --git a/src/core/RSettings.cpp b/src/core/RSettings.cpp
-index c6c31cbf5..c51b59ce6 100644
---- a/src/core/RSettings.cpp
-+++ b/src/core/RSettings.cpp
-@@ -367,6 +367,8 @@ QString RSettings::getApplicationPath() {
-         ret.cdUp();
-     }
- 
-+    ret.cd("../lib");
-+
-     return ret.path();
- }
- 
-@@ -1268,7 +1270,7 @@ QString RSettings::getRevisionString() {
- }
- 
- QString RSettings::getReleaseDate() {
--    return __DATE__;
-+    return "";
- }
- 
- int RSettings::getSnapRange() {
diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
deleted file mode 100644
index 1d273cbb30b9..000000000000
--- a/pkgs/applications/misc/qcad/default.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  pkg-config,
-  qmake,
-  qttools,
-  boost,
-  libGLU,
-  muparser,
-  qtbase,
-  qtscript,
-  qtsvg,
-  qtxmlpatterns,
-  qtmacextras,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qcad";
-  version = "3.32.6.0";
-
-  src = fetchFromGitHub {
-    name = "${finalAttrs.pname}-${finalAttrs.version}-src";
-    owner = "qcad";
-    repo = "qcad";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7PckPPD7CWd+IQWTLhr5+vizIjPpRdva2yDOyC6t0Uc=";
-  };
-
-  patches = [
-    # Patch directory lookup, remove __DATE__ and executable name
-    ./application-dir.patch
-  ];
-
-  postPatch = ''
-    if ! [ -d src/3rdparty/qt-labs-qtscriptgenerator-${qtbase.version} ]; then
-      mkdir src/3rdparty/qt-labs-qtscriptgenerator-${qtbase.version}
-      cp \
-        src/3rdparty/qt-labs-qtscriptgenerator-5.14.0/qt-labs-qtscriptgenerator-5.14.0.pro \
-        src/3rdparty/qt-labs-qtscriptgenerator-${qtbase.version}/qt-labs-qtscriptgenerator-${qtbase.version}.pro
-    fi
-  '';
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost
-    libGLU
-    muparser
-    qtbase
-    qtscript
-    qtsvg
-    qtxmlpatterns
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    qtmacextras
-  ];
-
-  qmakeFlags = [
-    "MUPARSER_DIR=${muparser}"
-    "INSTALLROOT=$(out)"
-    "BOOST_DIR=${boost.dev}"
-    "QMAKE_CXXFLAGS=-std=c++14"
-  ];
-
-  qtWrapperArgs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--prefix DYLD_LIBRARY_PATH : ${placeholder "out"}/lib"
-    ];
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm555 release/qcad-bin $out/bin/qcad
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install -Dm555 release/QCAD.app/Contents/MacOS/QCAD $out/bin/qcad
-    mkdir -p $out/lib
-  ''
-  + ''
-    install -Dm555 -t $out/lib release/libspatialindexnavel${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadcore${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadentity${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadgrid${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadsnap${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadoperations${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadstemmer${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadspatialindex${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadgui${stdenv.hostPlatform.extensions.sharedLibrary}
-    install -Dm555 -t $out/lib release/libqcadecmaapi${stdenv.hostPlatform.extensions.sharedLibrary}
-
-    install -Dm444 -t $out/share/applications qcad.desktop
-    install -Dm644 scripts/qcad_icon.png $out/share/icons/hicolor/256x256/apps/org.qcad.QCAD.png
-    cp -r scripts $out/lib
-    cp -r plugins $out/lib/plugins
-    cp -r patterns $out/lib/patterns
-    cp -r fonts $out/lib/fonts
-    cp -r libraries $out/lib/libraries
-    cp -r linetypes $out/lib/linetypes
-    cp -r ts $out/lib/ts
-
-    # workaround to fix the library browser:
-    rm -r $out/lib/plugins/sqldrivers
-    ln -s -t $out/lib/plugins ${qtbase}/${qtbase.qtPluginPrefix}/sqldrivers
-
-    rm -r $out/lib/plugins/printsupport
-    ln -s -t $out/lib/plugins ${qtbase}/${qtbase.qtPluginPrefix}/printsupport
-
-    rm -r $out/lib/plugins/imageformats
-    ln -s -t $out/lib/plugins ${qtbase}/${qtbase.qtPluginPrefix}/imageformats
-
-    install -Dm644 scripts/qcad_icon.svg $out/share/icons/hicolor/scalable/apps/org.qcad.QCAD.svg
-
-    installManPage qcad.1
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "2D CAD package based on Qt";
-    homepage = "https://qcad.org";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "qcad";
-    maintainers = with lib.maintainers; [ yvesf ];
-    platforms = qtbase.meta.platforms;
-  };
-})
diff --git a/pkgs/by-name/qc/qcad/application-dir.patch b/pkgs/by-name/qc/qcad/application-dir.patch
new file mode 100644
index 000000000000..84782e1e7178
--- /dev/null
+++ b/pkgs/by-name/qc/qcad/application-dir.patch
@@ -0,0 +1,35 @@
+diff --git a/src/core/RS.cpp b/src/core/RS.cpp
+index d8a135d6f..659795dbb 100644
+--- a/src/core/RS.cpp
++++ b/src/core/RS.cpp
+@@ -151,7 +151,7 @@ QStringList RS::getDirectoryList(const QString& subDirectory) {
+     dirList.append(appDir + "/../../../" + subDirectory);
+     dirList.append(QDir::currentPath() + "/" + subDirectory);
+ #else
+-    dirList.append(appDir + "/" + subDirectory);
++    dirList.append(appDir + "/../lib/" + subDirectory);
+ #endif
+ 
+     /*
+diff --git a/src/core/RSettings.cpp b/src/core/RSettings.cpp
+index c6c31cbf5..c51b59ce6 100644
+--- a/src/core/RSettings.cpp
++++ b/src/core/RSettings.cpp
+@@ -367,6 +367,8 @@ QString RSettings::getApplicationPath() {
+         ret.cdUp();
+     }
+ 
++    ret.cd("../lib");
++
+     return ret.path();
+ }
+ 
+@@ -1268,7 +1270,7 @@ QString RSettings::getRevisionString() {
+ }
+ 
+ QString RSettings::getReleaseDate() {
+-    return __DATE__;
++    return "";
+ }
+ 
+ int RSettings::getSnapRange() {
diff --git a/pkgs/by-name/qc/qcad/package.nix b/pkgs/by-name/qc/qcad/package.nix
new file mode 100644
index 000000000000..502bc3030932
--- /dev/null
+++ b/pkgs/by-name/qc/qcad/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  qt5,
+  boost,
+  libGLU,
+  muparser,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qcad";
+  version = "3.32.6.0";
+
+  src = fetchFromGitHub {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-src";
+    owner = "qcad";
+    repo = "qcad";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7PckPPD7CWd+IQWTLhr5+vizIjPpRdva2yDOyC6t0Uc=";
+  };
+
+  patches = [
+    # Patch directory lookup, remove __DATE__ and executable name
+    ./application-dir.patch
+  ];
+
+  postPatch = ''
+    if ! [ -d src/3rdparty/qt-labs-qtscriptgenerator-${qt5.qtbase.version} ]; then
+      mkdir src/3rdparty/qt-labs-qtscriptgenerator-${qt5.qtbase.version}
+      cp \
+        src/3rdparty/qt-labs-qtscriptgenerator-5.14.0/qt-labs-qtscriptgenerator-5.14.0.pro \
+        src/3rdparty/qt-labs-qtscriptgenerator-${qt5.qtbase.version}/qt-labs-qtscriptgenerator-${qt5.qtbase.version}.pro
+    fi
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    qt5.qmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    libGLU
+    muparser
+    qt5.qtbase
+    qt5.qtscript
+    qt5.qtsvg
+    qt5.qtxmlpatterns
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    qt5.qtmacextras
+  ];
+
+  qmakeFlags = [
+    "MUPARSER_DIR=${muparser}"
+    "INSTALLROOT=$(out)"
+    "BOOST_DIR=${boost.dev}"
+    "QMAKE_CXXFLAGS=-std=c++14"
+  ];
+
+  qtWrapperArgs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "--prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--prefix DYLD_LIBRARY_PATH : ${placeholder "out"}/lib"
+    ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm555 release/qcad-bin $out/bin/qcad
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install -Dm555 release/QCAD.app/Contents/MacOS/QCAD $out/bin/qcad
+    mkdir -p $out/lib
+  ''
+  + ''
+    install -Dm555 -t $out/lib release/libspatialindexnavel${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadcore${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadentity${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadgrid${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadsnap${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadoperations${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadstemmer${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadspatialindex${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadgui${stdenv.hostPlatform.extensions.sharedLibrary}
+    install -Dm555 -t $out/lib release/libqcadecmaapi${stdenv.hostPlatform.extensions.sharedLibrary}
+
+    install -Dm444 -t $out/share/applications qcad.desktop
+    install -Dm644 scripts/qcad_icon.png $out/share/icons/hicolor/256x256/apps/org.qcad.QCAD.png
+    cp -r scripts $out/lib
+    cp -r plugins $out/lib/plugins
+    cp -r patterns $out/lib/patterns
+    cp -r fonts $out/lib/fonts
+    cp -r libraries $out/lib/libraries
+    cp -r linetypes $out/lib/linetypes
+    cp -r ts $out/lib/ts
+
+    # workaround to fix the library browser:
+    rm -r $out/lib/plugins/sqldrivers
+    ln -s -t $out/lib/plugins ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/sqldrivers
+
+    rm -r $out/lib/plugins/printsupport
+    ln -s -t $out/lib/plugins ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/printsupport
+
+    rm -r $out/lib/plugins/imageformats
+    ln -s -t $out/lib/plugins ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/imageformats
+
+    install -Dm644 scripts/qcad_icon.svg $out/share/icons/hicolor/scalable/apps/org.qcad.QCAD.svg
+
+    installManPage qcad.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "2D CAD package based on Qt";
+    homepage = "https://qcad.org";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "qcad";
+    maintainers = with lib.maintainers; [ yvesf ];
+    platforms = qt5.qtbase.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a2500b65d51..fd5e78f68778 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10689,8 +10689,6 @@ with pkgs;
 
   qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
 
-  qcad = libsForQt5.callPackage ../applications/misc/qcad { };
-
   qctools = libsForQt5.callPackage ../applications/video/qctools { };
 
   qelectrotech = libsForQt5.callPackage ../applications/misc/qelectrotech { };
