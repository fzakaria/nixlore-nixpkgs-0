From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] qt6: 6.11.2 -> 6.12.0
Date: Thu, 08 Oct 2026 18:09:48 +0000
Message-ID: <571813.patch.67c8881f9154@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/67c8881f9154d5dfb6af18d865bc35ce43a3c57d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- qtbase: rebase + combine macdeployqt patches
- qtdeclarative: refresh patches
- qtmultimedia: don't dlopen pipewire
- qtwebengine: switch to standalone build, disable debug assertions, refresh patches
---
 pkgs/development/libraries/qt-6/fetch.sh      |   2 +-
 .../libraries/qt-6/modules/qtbase/default.nix |  20 +-
 .../modules/qtbase/macdeployqt-fixes.patch    |  34 ++
 .../qtbase/qmlimportscanner-import-path.patch |  16 -
 .../qtbase/skip-missing-qml-directory.patch   |  17 -
 .../qt-6/modules/qtdeclarative/default.nix    |   6 -
 .../use-versioned-import-path.patch           |  18 +-
 .../libraries/qt-6/modules/qtmqtt.nix         |   4 +-
 .../qt-6/modules/qtmultimedia/default.nix     |   2 +
 .../qt-6/modules/qtwebengine/default.nix      |  10 +-
 .../modules/qtwebengine/locales-path.patch    |  16 +-
 pkgs/development/libraries/qt-6/srcs.nix      | 336 +++++++++---------
 12 files changed, 229 insertions(+), 252 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/macdeployqt-fixes.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch

diff --git a/pkgs/development/libraries/qt-6/fetch.sh b/pkgs/development/libraries/qt-6/fetch.sh
index e97e92bf7f8c..e6f1cd09cf68 100644
--- a/pkgs/development/libraries/qt-6/fetch.sh
+++ b/pkgs/development/libraries/qt-6/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.qt.io/official_releases/qt/6.11/6.11.2/submodules/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.qt.io/official_releases/qt/6.12/6.12.0/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 3704ac8354ed..5fcb4799bd70 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -239,24 +239,8 @@ stdenv.mkDerivation {
     ./use-cmake-from-path.patch
 
     # macdeployqt fixes
-    # get qmlimportscanner location from environment variable
-    ./find-qmlimportscanner.patch
-    # pass QML2_IMPORT_PATH from environment to qmlimportscanner
-    ./qmlimportscanner-import-path.patch
-    # don't pass qtbase's QML directory to qmlimportscanner if it's empty
-    ./skip-missing-qml-directory.patch
-
-    # another crash fix
-    (fetchpatch {
-      url = "https://github.com/qt/qtbase/commit/515cbbacfba9f4259c9c3b0714a31222c2b4c879.diff";
-      hash = "sha256-93tzp4O7dZxRZv7ilN/gbQSVmaeOGmxpYgM7aomN0n8=";
-    })
-
-    # icon loading fix
-    (fetchpatch {
-      url = "https://github.com/qt/qtbase/commit/85420d5d4f78a6ba4cf70ed8ee092e0ef4fb9a54.diff";
-      hash = "sha256-BFL1mtwzEH0uUYbeUZDC2Fcp9pjBhtSYOaSxxVILe30=";
-    })
+    # FIXME: these should probably be a wrapper
+    ./macdeployqt-fixes.patch
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/macdeployqt-fixes.patch b/pkgs/development/libraries/qt-6/modules/qtbase/macdeployqt-fixes.patch
new file mode 100644
index 000000000000..13c276401292
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/macdeployqt-fixes.patch
@@ -0,0 +1,34 @@
+diff --git a/src/tools/macdeployqt/shared/shared.cpp b/src/tools/macdeployqt/shared/shared.cpp
+index d1b5694df62..7d9eef816e0 100644
+--- a/src/tools/macdeployqt/shared/shared.cpp
++++ b/src/tools/macdeployqt/shared/shared.cpp
+@@ -1302,6 +1302,10 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
+     if (qmlImportScannerPath.isEmpty())
+         qmlImportScannerPath = QCoreApplication::applicationDirPath() + "/qmlimportscanner";
+ 
++    // Fallback: Pass qml import scanner via environment variable
++    if (!QFile::exists(qmlImportScannerPath))
++        qmlImportScannerPath = ::qgetenv("NIX_QMLIMPORTSCANNER");
++
+     // Verify that we found a qmlimportscanner binary
+     if (!QFile::exists(qmlImportScannerPath)) {
+         LogError() << "qmlimportscanner not found at" << qmlImportScannerPath;
+@@ -1318,7 +1322,17 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
+     }
+     for (const QString &importPath : qmlImportPaths)
+         argumentList << "-importPath" << importPath;
+-    for (const QString &importPath : QLibraryInfo::paths(QLibraryInfo::QmlImportsPath))
++    for (const QString &importPath : QLibraryInfo::paths(QLibraryInfo::QmlImportsPath)) {
++        if (QFile::exists(importPath)) {
++            argumentList << "-importPath" << importPath;
++        }
++    }
++
++    // In a modularized installation of qt as we have in Nix, instead, we will
++    // read the paths from the environment, as they are spread in multiple
++    // locations and normally set in the environment like this
++    auto envQmlImportPaths = ::qgetenv("QML2_IMPORT_PATH").split(':');
++    for (const QString &importPath : envQmlImportPaths)
+         argumentList << "-importPath" << importPath;
+ 
+     // run qmlimportscanner
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch b/pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch
deleted file mode 100644
index e99dd5a90363..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- a/src/tools/macdeployqt/shared/shared.cpp
-+++ b/src/tools/macdeployqt/shared/shared.cpp
-@@ -1300,6 +1300,13 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
-     argumentList.append( "-importPath");
-     argumentList.append(qmlImportsPath);
- 
-+    // In a modularized installation of qt as we have in Nix, instead, we will
-+    // read the paths from the environment, as they are spread in multiple
-+    // locations and normally set in the environment like this
-+    auto envQmlImportPaths = ::qgetenv("QML2_IMPORT_PATH").split(':');
-+    for (const QString &importPath : envQmlImportPaths)
-+        argumentList << "-importPath" << importPath;
-+
-     // run qmlimportscanner
-     QProcess qmlImportScanner;
-     qmlImportScanner.start(qmlImportScannerPath, argumentList);
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch b/pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch
deleted file mode 100644
index bb6257ca31d7..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/src/tools/macdeployqt/shared/shared.cpp
-+++ b/src/tools/macdeployqt/shared/shared.cpp
-@@ -1300,9 +1300,12 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
-     }
-     for (const QString &importPath : qmlImportPaths)
-         argumentList << "-importPath" << importPath;
-+
-     QString qmlImportsPath = QLibraryInfo::path(QLibraryInfo::QmlImportsPath);
--    argumentList.append( "-importPath");
--    argumentList.append(qmlImportsPath);
-+    if (QFile::exists(qmlImportsPath)) {
-+        argumentList.append( "-importPath");
-+        argumentList.append(qmlImportsPath);
-+    }
- 
-     // In a modularized installation of qt as we have in Nix, instead, we will
-     // read the paths from the environment, as they are spread in multiple
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 36089460fc4e..786229c5651b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -43,12 +43,6 @@ qtModule {
       hash = "sha256-ESy35OlmsvI4yFQ/rFT8oelOUBCwCmlcbQJvwcTrCig=";
       revert = true;
     })
-
-    # backport fix recommended by KDE
-    (fetchpatch {
-      url = "https://codereview.qt-project.org/changes/qt%2Fqtdeclarative~768697/revisions/4/patch?download&raw";
-      hash = "sha256-HiHAWbLr2MaZpw+yaA+JIveYory5cWkL2ZNf3zveYX4=";
-    })
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch b/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch
index 6de31fae7a77..52f098970dd3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch
@@ -1,14 +1,12 @@
 diff --git a/src/qml/qml/qqmltypeloader.cpp b/src/qml/qml/qqmltypeloader.cpp
-index 5d09bf21c6..eacc8ccaea 100644
+index 5f9c040c6f..5f34e49757 100644
 --- a/src/qml/qml/qqmltypeloader.cpp
 +++ b/src/qml/qml/qqmltypeloader.cpp
-@@ -1235,7 +1235,8 @@ QQmlTypeLoader::QQmlTypeLoader(QQmlEngine *engine)
-     // env import paths
-     addEnvImportPath("QML_IMPORT_PATH");
-     addEnvImportPath("QML2_IMPORT_PATH");
--
-+    addEnvImportPath("NIXPKGS_QT6_QML_IMPORT_PATH");
-+ 
-     addImportPath(QStringLiteral("qrc:/qt/qml"));
-     addImportPath(QStringLiteral("qrc:/qt-project.org/imports"));
+@@ -1278,6 +1278,7 @@ QQmlTypeLoader::QQmlTypeLoader(QV4::ExecutionEngine *engine)
  
+     addEnvPath("QML2_IMPORT_PATH", &QQmlTypeLoader::addImportPath);
+     addEnvPath("QML_IMPORT_PATH", &QQmlTypeLoader::addImportPath);
++    addEnvPath("NIXPKGS_QT6_QML_IMPORT_PATH", &QQmlTypeLoader::addImportPath);
+ 
+     const auto qmlImportPaths = QLibraryInfo::paths(QLibraryInfo::QmlImportsPath);
+     for (const auto &qmlImportPath : qmlImportPaths)
diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
index b5e6c6bc6e19..bd311a28c226 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
@@ -6,13 +6,13 @@
 
 qtModule rec {
   pname = "qtmqtt";
-  version = "6.11.2";
+  version = "6.12.0";
 
   src = fetchFromGitHub {
     owner = "qt";
     repo = "qtmqtt";
     tag = "v${version}";
-    hash = "sha256-Xg4vfVfYgruRXB6LSWFJWSMtsClJMtML+KhaQExWUGs=";
+    hash = "sha256-jbcw43rCgCMU234Y+Dn7R/Qgz8cZRLz93L4heBtV408=";
   };
 
   propagatedBuildInputs = [ qtbase ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 50829d0b0ef7..9ca66b53f4c5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -67,6 +67,8 @@ qtModule {
 
   cmakeFlags = [
     "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
+    # don't dlopen pipewire
+    "-DFEATURE_pipewire_symbolloader=0"
     "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
   ];
 
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 4e1ac46e2482..9582d2894b20 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -1,5 +1,6 @@
 {
   qtModule,
+  fetchzip,
   qtdeclarative,
   qtwebchannel,
   qtpositioning,
@@ -7,7 +8,6 @@
   buildPackages,
   bison,
   coreutils,
-  fetchpatch2,
   flex,
   gperf,
   ninja,
@@ -74,6 +74,13 @@
 
 qtModule {
   pname = "qtwebengine";
+
+  version = "6.140.0-rc";
+  src = fetchzip {
+    url = "https://download.qt.io/development_releases/qtwebengine/6.140.0-rc/qtwebengine-everywhere-src-6.140.0-rc.tar.xz";
+    hash = "sha256-ij7oWNkbzf98FwKjhub3lyvDb32G4qFtUiYJvdlw01Y=";
+  };
+
   nativeBuildInputs = [
     bison
     coreutils
@@ -181,7 +188,6 @@ qtModule {
     "-DQT_FEATURE_webengine_system_ffmpeg=ON"
     # android only. https://bugreports.qt.io/browse/QTBUG-100293
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
-    "-DQT_FEATURE_webengine_sanitizer=ON"
     "-DQT_FEATURE_webengine_kerberos=ON"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
index c16365f63890..37a24cd7c05c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
@@ -1,8 +1,8 @@
 diff --git a/src/core/api/CMakeLists.txt b/src/core/api/CMakeLists.txt
-index dbe881ecf..9ba6ceffe 100644
+index ed57aa1c8..19c3de0e2 100644
 --- a/src/core/api/CMakeLists.txt
 +++ b/src/core/api/CMakeLists.txt
-@@ -214,7 +214,7 @@ if(QT_FEATURE_framework)
+@@ -227,7 +227,7 @@ if(QT_FEATURE_framework)
      )
  
  else()
@@ -12,16 +12,16 @@ index dbe881ecf..9ba6ceffe 100644
          DESTINATION ${locale_install_path}
          CONFIGURATIONS ${config}
 diff --git a/src/core/web_engine_library_info.cpp b/src/core/web_engine_library_info.cpp
-index ef88a59b8..d63de34c8 100644
+index 5dfb3c042..264510eb0 100644
 --- a/src/core/web_engine_library_info.cpp
 +++ b/src/core/web_engine_library_info.cpp
-@@ -198,7 +198,8 @@ QString localesPath()
+@@ -233,7 +233,8 @@ QString localesPath()
              candidatePaths << getResourcesPath(frameworkBundle()) % QDir::separator()
                              % "qtwebengine_locales"_L1;
  #endif
--            candidatePaths << QLibraryInfo::path(QLibraryInfo::TranslationsPath) % QDir::separator()
+-            for (auto &p : QLibraryInfo::paths(QLibraryInfo::TranslationsPath))
 +            // Nixpkgs: match the changes made in CMakeLists.txt
-+            candidatePaths << QLibraryInfo::path(QLibraryInfo::DataPath) % QDir::separator()
-                             % "qtwebengine_locales"_L1;
++            for (auto &p : QLibraryInfo::paths(QLibraryInfo::DataPath))
+                 candidatePaths << p % QDir::separator() % "qtwebengine_locales"_L1;
              candidatePaths << fallbackDir();
-         } else {
+         }
diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
index c6688d20db77..7aa03f211d9e 100644
--- a/pkgs/development/libraries/qt-6/srcs.nix
+++ b/pkgs/development/libraries/qt-6/srcs.nix
@@ -4,339 +4,331 @@
 
 {
   qt3d = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qt3d-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0adczdz74mlmrb8w7hzjln1902isn7bgfbzpr1r18wasg6j8a4a1";
-      name = "qt3d-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qt3d-everywhere-src-6.12.0.tar.xz";
+      sha256 = "16pmzvvjai77yphn2d1r20y1ys5208i3dm7d3jbrwv2wjj4p8vyi";
+      name = "qt3d-everywhere-src-6.12.0.tar.xz";
     };
   };
   qt5compat = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qt5compat-everywhere-src-6.11.2.tar.xz";
-      sha256 = "11s225zq0hskkq61rrfhy65aqzdny7np00c75ngnl2ci6gz21hv8";
-      name = "qt5compat-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qt5compat-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0ki6b75hng2sml84yj6w98vlhssmgxzynwqwldzjlccm6wl1rkvq";
+      name = "qt5compat-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtactiveqt = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtactiveqt-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0g3ak3jmh4fqjl0xh3vcj7hlw7k7902b2arqxa304hmh1s0dmblx";
-      name = "qtactiveqt-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtactiveqt-everywhere-src-6.12.0.tar.xz";
+      sha256 = "00qx8l4663mgr8hxjzxf1mysj1svnqj2y2m7qj2w11hmg5l2bf83";
+      name = "qtactiveqt-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtbase = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtbase-everywhere-src-6.11.2.tar.xz";
-      sha256 = "08ng4gns21a3za3qszzw3yp3a2pxipma1zrl870xi97mrbn00bjv";
-      name = "qtbase-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtbase-everywhere-src-6.12.0.tar.xz";
+      sha256 = "01qk2cw34xk60v0i6gipab0r3gvann7ndmw8iimzr03v7hbbsld9";
+      name = "qtbase-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtcanvaspainter = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtcanvaspainter-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0q77hc83ynvnagwxa9z0j9rwvlzmyig06kklb7v5zvyfa1ra544a";
-      name = "qtcanvaspainter-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtcanvaspainter-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1qhra4j0f0yjwr1k426lgagv0akhw9gwlij32pimhz7g7dy79h09";
+      name = "qtcanvaspainter-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtcharts = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtcharts-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0agvnva90diqvllfvrd1smicar6nlv5pjqvwjfg509fih4xyasah";
-      name = "qtcharts-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtcharts-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1yrb0v196yhcmk2sp30bhq7458z69y19bfx192974y2w8nchapnw";
+      name = "qtcharts-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtconnectivity = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtconnectivity-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0dv0bqlvfdphk2a5pzq7fm222h6zvy87k18aaamq7585pmbimc45";
-      name = "qtconnectivity-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtconnectivity-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0m0ra93qzrjg62jzb9671s691h7nhix0r522ib7pyhqz5kqgflgd";
+      name = "qtconnectivity-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtdatavis3d = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtdatavis3d-everywhere-src-6.11.2.tar.xz";
-      sha256 = "07b61fkdzkhv3hfa7r6vfadd72bnyk4cgqwws5ns3y6nqlcnjknj";
-      name = "qtdatavis3d-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtdatavis3d-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1p4qmaxqsd3yac5rg5sxizc572dlq5sv0dg3d5zzz08yxd4bjyaz";
+      name = "qtdatavis3d-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtdeclarative = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtdeclarative-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0c5lqr8kbrfvaxh147d92vqbcirw7wj94sxwx8ih2f3ya5q7nnr1";
-      name = "qtdeclarative-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtdeclarative-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0q4jkj41ws23w0p7im2p65qxwxm382kxzydfkfskp5z10ck3l7ri";
+      name = "qtdeclarative-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtdoc = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtdoc-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1dsfnlsk0kihz55fnmyrybya9x3s88nam9jfpb5g68vk4n9if9sn";
-      name = "qtdoc-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtdoc-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0zm5q85dh63y74s88a4m8cvbssyr882zm3g2zhsc5i2i2l89vr74";
+      name = "qtdoc-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtgraphs = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtgraphs-everywhere-src-6.11.2.tar.xz";
-      sha256 = "08cbzc0146j4d18dlqsw0qbilhcwk1hi9h8n84adsigs9a2hj8cz";
-      name = "qtgraphs-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtgraphs-everywhere-src-6.12.0.tar.xz";
+      sha256 = "132d79sm1k6f8ds7gh35c32dscayjwy8w7xhjhfhaislg1lfki0q";
+      name = "qtgraphs-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtgrpc = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtgrpc-everywhere-src-6.11.2.tar.xz";
-      sha256 = "14xdchng4sn90r2cva7wxrqlyzncpwkj11gscm4z73q5y0blcha4";
-      name = "qtgrpc-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtgrpc-everywhere-src-6.12.0.tar.xz";
+      sha256 = "177gqcp0j5hzxia18zbfli1fkvxr7p0sr6ia7dy3vszvwp25463p";
+      name = "qtgrpc-everywhere-src-6.12.0.tar.xz";
     };
   };
   qthttpserver = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qthttpserver-everywhere-src-6.11.2.tar.xz";
-      sha256 = "13mxwy5h41c96ykdkxlxcdf2pqv2gswyvyzxrzsj13x55cxpdxgh";
-      name = "qthttpserver-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qthttpserver-everywhere-src-6.12.0.tar.xz";
+      sha256 = "190lg1ymc0hzx391rrrmsrcylgbsib0s9hgnll797l2i8lk41q7d";
+      name = "qthttpserver-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtimageformats = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtimageformats-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1y0123s8hry81059w8x46fv0i0425zv99g09cc3m0rabyc08kkff";
-      name = "qtimageformats-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtimageformats-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0qkpyr2jha8kj79hzs4lxp3n71ry2y12c5hxgxm6ppmqblmi6hq9";
+      name = "qtimageformats-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtlanguageserver = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtlanguageserver-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0ppw27jsqsih48sd0iizfc2jwsxya8z0a9vjjaqhxjplxir45g1q";
-      name = "qtlanguageserver-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtlanguageserver-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0va2g8xynrp9jgpl256bsa05mnpqznxr2kmmn1gnrh30fgiij8am";
+      name = "qtlanguageserver-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtlocation = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtlocation-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0fn2clzz2wmc3lwzqlkwk07scvmmdhim1ihpxkv7dg8zw3nafl2d";
-      name = "qtlocation-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtlocation-everywhere-src-6.12.0.tar.xz";
+      sha256 = "03gmn32419mri9p5znq7qnnlpydbiqmadzg9as3mxfcygkard1i1";
+      name = "qtlocation-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtlottie = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtlottie-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0lj8a90frd265waypkwghabj0r9h5p6vh1dlrjksksyr2qkp2g7m";
-      name = "qtlottie-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtlottie-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0zlrbmdblfyy53xqjss0a7hzzvdnmfy08y2fra66yrpj2z4h93vb";
+      name = "qtlottie-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtmultimedia = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtmultimedia-everywhere-src-6.11.2.tar.xz";
-      sha256 = "17yd17qm0jxfimkqs843z5m86ciif1pcs8h66vdkqybbxh15wywn";
-      name = "qtmultimedia-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtmultimedia-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0bd6jgm59zawwinm2szq3y3pav27rrfhz52wd2ha4yr5chxzahri";
+      name = "qtmultimedia-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtnetworkauth = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtnetworkauth-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0nx03zab9jrzkrwali45czswlniwbh0v0nx17wwj8y5bfwqc50qc";
-      name = "qtnetworkauth-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtnetworkauth-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1n2yfqwppcyr92ppg8svjg2da3y3a9xaqwx8v9sigli4lzhppm0p";
+      name = "qtnetworkauth-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtopenapi = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtopenapi-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1873byinl4ikm3bncz869fjhn1z2jwj9s0bg3h9ncnn4kl0fp74b";
-      name = "qtopenapi-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtopenapi-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0ix8lm3zi1fzl43k8z7y09g4lpqjp3nlxv3925w3w8yjba5nn9s6";
+      name = "qtopenapi-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtpositioning = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtpositioning-everywhere-src-6.11.2.tar.xz";
-      sha256 = "16blmv0plbh0l214q6phfp7jb18201cyqk66v8555cd38fnibkyq";
-      name = "qtpositioning-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtpositioning-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0qv7wyb0c3r7aqwsy56zsw4avxr56fzqp4z7l02knhf7z88d8q5h";
+      name = "qtpositioning-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtquick3d = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquick3d-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1d1pcy9ipjsipczrassn6h9jq2bx7v1457fg6wx3f9nvivqf3f1s";
-      name = "qtquick3d-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtquick3d-everywhere-src-6.12.0.tar.xz";
+      sha256 = "17j25rd516m6g4n00qld7qim1gvnnchfh2kpzqraddazsbdnxvbc";
+      name = "qtquick3d-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtquick3dphysics = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquick3dphysics-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0vmqvr68qq0caglackln225xj3p8srdycykw3m44iz458b7j8nhw";
-      name = "qtquick3dphysics-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtquick3dphysics-everywhere-src-6.12.0.tar.xz";
+      sha256 = "10dl30lmf7xrfsawh2jrm2gxgl5hyr8awrbasdcwfxs6gqa27nwd";
+      name = "qtquick3dphysics-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtquickeffectmaker = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquickeffectmaker-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1dswhg102b09x3p3iyldmwkhnkphcisl4jp2dbisacz9hirdq8vr";
-      name = "qtquickeffectmaker-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtquickeffectmaker-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1b335jf73ywhrzvr9rihhxy8yb4rcplqyzmz3jcx7s9mk0y8q319";
+      name = "qtquickeffectmaker-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtquicktimeline = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquicktimeline-everywhere-src-6.11.2.tar.xz";
-      sha256 = "05qxi1gqv02af28rlzlbmxc4v939i920gqblvrfh9i50002z22i5";
-      name = "qtquicktimeline-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtquicktimeline-everywhere-src-6.12.0.tar.xz";
+      sha256 = "06fsz0161jfbdkn64irkd04mj1p681pm485dy09w2y0lhhy1a6b9";
+      name = "qtquicktimeline-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtremoteobjects = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtremoteobjects-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1zbwg7pzswibjjx2vgcl3r4v47xhdwk0c9bik8bv3hlyg60rc32y";
-      name = "qtremoteobjects-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtremoteobjects-everywhere-src-6.12.0.tar.xz";
+      sha256 = "02amlpw51giz993d1x6nn9x2spay4nc5zgg99bsxg16cyy0gdyjl";
+      name = "qtremoteobjects-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtscxml = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtscxml-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1zrmxhf2a58dynbxij08vxa6x7b6jllcfwvrhlhgpgzqlyxw957m";
-      name = "qtscxml-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtscxml-everywhere-src-6.12.0.tar.xz";
+      sha256 = "10w3wcml88ypjs6cl4vr0gm9ad1nklj6ybs1bb6nn9c3ndslih5d";
+      name = "qtscxml-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtsensors = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtsensors-everywhere-src-6.11.2.tar.xz";
-      sha256 = "069ij142dvh4spqp9584pfqqj8265x659xb35wcf5s1jzd6y9j38";
-      name = "qtsensors-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtsensors-everywhere-src-6.12.0.tar.xz";
+      sha256 = "144h65071qpvvaxqwkn37rrjakc0xixislqvg9vyz340x25za7c6";
+      name = "qtsensors-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtserialbus = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtserialbus-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1h9nvwhbfhb5js0458ha653n04d46m70j4gh8gn4bc7njnxcj1lg";
-      name = "qtserialbus-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtserialbus-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0f6zbdgq2z59di72zygd17q9i01igihhnz49lxdhrlprmwjcr68h";
+      name = "qtserialbus-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtserialport = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtserialport-everywhere-src-6.11.2.tar.xz";
-      sha256 = "13md2wdypib4wjw3mai8hqfyjjs4l67232dnxjr32ks42qv76fnz";
-      name = "qtserialport-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtserialport-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1hvipnycsrwxn7kkxaxshhn4d760bhjl24zsr5bnwipf9sjqd25s";
+      name = "qtserialport-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtshadertools = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtshadertools-everywhere-src-6.11.2.tar.xz";
-      sha256 = "070b41mzqf1b7xnxn2mh7ap79s2702a7bcwhd1c6axkmnyw4cl40";
-      name = "qtshadertools-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtshadertools-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1ax2zsxkr1wq04p3zqcpjk34vwmxf6yz5sxdvjgz7bhsdr1lzn67";
+      name = "qtshadertools-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtspeech = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtspeech-everywhere-src-6.11.2.tar.xz";
-      sha256 = "166bqmcffdncyr64zw4h99c9ng19nk30ys371br4j03ikpf0a7cw";
-      name = "qtspeech-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtspeech-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1nrk978dn9nyma2mav1xyh96i6gvpy12bazy80vk9aalxrdwwq4s";
+      name = "qtspeech-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtsvg = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtsvg-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0xhq64622f6iz42xj4dn0jjgs4jwd9gbi1zyczxjck58xizk756m";
-      name = "qtsvg-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtsvg-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0cck0aj78cbm04x7334zlq95jg95sgsgf3mnp6qqfyf99r9kkaz4";
+      name = "qtsvg-everywhere-src-6.12.0.tar.xz";
     };
   };
   qttasktree = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qttasktree-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1n1yq8hws4yq0raanfkjj2r4z671mic2dspg2p6sc5hny292jxn0";
-      name = "qttasktree-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qttasktree-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0pkbb4srdxphkxp7dwlx0dxd7ckrdaaly3fpiyy7zn623w6sr36j";
+      name = "qttasktree-everywhere-src-6.12.0.tar.xz";
     };
   };
   qttools = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qttools-everywhere-src-6.11.2.tar.xz";
-      sha256 = "07h4nhk02izczi1wz6dh7gab84vzk7rkm30wwq4pwbsibkrmm9wy";
-      name = "qttools-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qttools-everywhere-src-6.12.0.tar.xz";
+      sha256 = "14q62swgpfmxdrpqnaraq9mz7155xrf12pxdf2j8cr2924v8zawd";
+      name = "qttools-everywhere-src-6.12.0.tar.xz";
     };
   };
   qttranslations = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qttranslations-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0560cyg3j4fcsq7ikb7rraa8g5ymi9lscmmhqfmryylklz0q85h2";
-      name = "qttranslations-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qttranslations-everywhere-src-6.12.0.tar.xz";
+      sha256 = "1fvbdxzkb5dzi8psng5p180pp89yh1lvnyfq7gr77wnn6069r4l5";
+      name = "qttranslations-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtvirtualkeyboard = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtvirtualkeyboard-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0bvwci70c4ng5zgzj621a723p22v58cmzbprbz6llkjw99rjcsjc";
-      name = "qtvirtualkeyboard-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtvirtualkeyboard-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0w016mngzpmpcbxpljdm3dznms8fyphyflvqknaqd3v4yhl3dbia";
+      name = "qtvirtualkeyboard-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtwayland = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwayland-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1pzr4a11dmlbpzfgcm7z95cvnm2r5pq71pg80vsi0aik75g63dwf";
-      name = "qtwayland-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtwayland-everywhere-src-6.12.0.tar.xz";
+      sha256 = "00jd9v3ipjzdbb6c8jkajrn5qki8a0zsbrmj78530g5vy6ydj55f";
+      name = "qtwayland-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtwebchannel = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebchannel-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0pspql8j7yxjvvxwibavb4kw5lidh6a62rcjqbq8ga5xb2bi9czy";
-      name = "qtwebchannel-everywhere-src-6.11.2.tar.xz";
-    };
-  };
-  qtwebengine = {
-    version = "6.11.2";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebengine-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0qy1lyykwwkp288v0y5kqnd1pmz8frzicpgfcldkv4zz02mc20b1";
-      name = "qtwebengine-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtwebchannel-everywhere-src-6.12.0.tar.xz";
+      sha256 = "09x3vjigy1kkvs49vxwxbc6nz1snlmlwxzd42v6c2csvhmjgpzcs";
+      name = "qtwebchannel-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtwebsockets = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebsockets-everywhere-src-6.11.2.tar.xz";
-      sha256 = "18y9ycpmny1czkqz7c97hp7l89vxj34h56y5wf87czy3hg1jbzib";
-      name = "qtwebsockets-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtwebsockets-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0cas8nvia4hx93bzw881r979zpv8i7lp6505xa6zmyymbhv0ls91";
+      name = "qtwebsockets-everywhere-src-6.12.0.tar.xz";
     };
   };
   qtwebview = {
-    version = "6.11.2";
+    version = "6.12.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebview-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0k0zi0pzbcvrrjfzhim55rbaar4xrdmpip9y5ppxxnl9xq4y28by";
-      name = "qtwebview-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.12/6.12.0/submodules/qtwebview-everywhere-src-6.12.0.tar.xz";
+      sha256 = "0kjh5iwn18w5658d210l666a50icgpdscb3a934pykb14li69q5y";
+      name = "qtwebview-everywhere-src-6.12.0.tar.xz";
     };
   };
 }
