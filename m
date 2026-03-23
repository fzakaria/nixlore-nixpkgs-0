From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyside6: 6.10 -> 6.11
Date: Mon, 23 Mar 2026 15:24:40 +0000
Message-ID: <502680.patch.0698f1c1e614@nixpkgs.nixlore.dev>
In-Reply-To: <502680@nixpkgs.nixlore.dev>
References: <502680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502680/commits/0698f1c1e614d519aa5f8949de9c9b4b9f77e49c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now even more split!
---
 .../python-modules/pyside6/default.nix        | 13 ++--
 .../python-modules/pyside6/fix-paths.patch    | 13 ++++
 .../shiboken6-generator/default.nix           | 70 +++++++++++++++++
 .../fix-include-qt-headers.patch              | 75 ++++++++++++++++++
 .../python-modules/shiboken6/default.nix      | 37 ++++-----
 .../shiboken6/fix-include-qt-headers.patch    | 76 -------------------
 pkgs/top-level/python-packages.nix            |  4 +
 7 files changed, 182 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyside6/fix-paths.patch
 create mode 100644 pkgs/development/python-modules/shiboken6-generator/default.nix
 create mode 100644 pkgs/development/python-modules/shiboken6-generator/fix-include-qt-headers.patch
 delete mode 100644 pkgs/development/python-modules/shiboken6/fix-include-qt-headers.patch

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 0a9621aaa2d2..f8165e7e8bc0 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -60,13 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/sources/pyside6";
 
   patches = [
-    # revert commit that breaks generated cmake files
-    (fetchpatch {
-      url = "https://code.qt.io/cgit/pyside/pyside-setup.git/patch/?id=05e328476f2d6ef8a0f3f44aca1e5b1cdb7499fc";
-      revert = true;
-      stripLen = 2;
-      hash = "sha256-PPLV5K+xp7ZdG0Tah1wpBdNWN7fsXvZh14eBzO0R55c=";
-    })
+    ./fix-paths.patch
   ];
 
   # Qt Designer plugin moved to a separate output to reduce closure size
@@ -120,7 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ shiboken6 ];
 
-  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+    "-Dis_pyside6_superproject_build=1"
+  ];
 
   dontWrapQtApps = true;
 
diff --git a/pkgs/development/python-modules/pyside6/fix-paths.patch b/pkgs/development/python-modules/pyside6/fix-paths.patch
new file mode 100644
index 000000000000..f064dbc046b5
--- /dev/null
+++ b/pkgs/development/python-modules/pyside6/fix-paths.patch
@@ -0,0 +1,13 @@
+--- a/libpyside/CMakeLists.txt
++++ b/libpyside/CMakeLists.txt
+@@ -162,8 +162,8 @@ configure_package_config_file(
+ 
+ # Install-tree / wheel configuration
+ set(PYSIDE_PYTHONPATH "")
+-set(PYSIDE_TYPESYSTEMS "typesystems")
+-set(PYSIDE_GLUE "glue")
++set(PYSIDE_TYPESYSTEMS "share/PySide6${pyside6_SUFFIX}/typesystems")
++set(PYSIDE_GLUE "share/PySide6${pyside6_SUFFIX}/glue")
+ set(PYSIDE_SOVERSION "${pyside6_library_so_version}")
+ 
+ configure_package_config_file(
diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
new file mode 100644
index 000000000000..680a952cdcfa
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchgit,
+  llvmPackages,
+  python,
+  cmake,
+  stdenv,
+}:
+
+let
+  stdenv' = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
+  pname = "shiboken6-generator";
+  version = "6.11.0";
+
+  src = fetchgit {
+    url = "https://code.qt.io/pyside/pyside-setup.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UbvH+wNiXjfMhaRUODx3p2cJmAz/dJ5kjPSprGKwsYg=";
+  };
+
+  patches = [
+    ./fix-include-qt-headers.patch
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/sources/shiboken6_generator";
+
+  nativeBuildInputs = [
+    cmake
+    python.pkgs.ninja
+    (python.withPackages (ps: [
+      ps.packaging
+      ps.setuptools
+    ]))
+  ];
+
+  buildInputs = [
+    llvmPackages.llvm
+    llvmPackages.libclang
+    python.pkgs.qt6.qtbase
+  ];
+
+  cmakeFlags = [
+    "-Dis_pyside6_superproject_build=1"
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    cd ../../..
+    chmod +w .
+    python3 setup.py egg_info --build-type=shiboken6-generator
+    cp -r shiboken6_generator.egg-info $out/${python.sitePackages}/
+  '';
+
+  meta = {
+    description = "Generator for the pyside6 Qt bindings - tools";
+    license = with lib.licenses; [
+      lgpl3Only
+      gpl2Only
+      gpl3Only
+    ];
+    homepage = "https://wiki.qt.io/Qt_for_Python";
+    changelog = "https://code.qt.io/cgit/pyside/pyside-setup.git/tree/doc/changelogs/changes-${finalAttrs.version}?h=v${finalAttrs.version}";
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+    mainProgram = "shiboken6";
+  };
+})
diff --git a/pkgs/development/python-modules/shiboken6-generator/fix-include-qt-headers.patch b/pkgs/development/python-modules/shiboken6-generator/fix-include-qt-headers.patch
new file mode 100644
index 000000000000..d8693a0701f6
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6-generator/fix-include-qt-headers.patch
@@ -0,0 +1,75 @@
+--- a/ApiExtractor/clangparser/compilersupport.cpp
++++ b/ApiExtractor/clangparser/compilersupport.cpp
+@@ -18,6 +18,7 @@
+ #include <QtCore/qprocess.h>
+ #include <QtCore/qstandardpaths.h>
+ #include <QtCore/qstringlist.h>
++#include <QtCore/qregularexpression.h>
+ 
+ #include <clang-c/Index.h>
+ 
+@@ -391,6 +392,13 @@ QByteArrayList emulatedCompilerOptions(LanguageLevel level)
+ {
+     QByteArrayList result;
+     HeaderPaths headerPaths;
++
++    bool isNixDebug = qgetenv("NIX_DEBUG").toInt() > 0;
++    // examples:
++    // /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-qtsensors-6.4.2-dev/include
++    // /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-qtbase-6.4.2-dev/include
++    QRegularExpression qtHeaderRegex(uR"(/[0-9a-z]{32}-qt[a-z0-9]+-)"_s);
++
+     switch (_optionsTriplet.compiler()) {
+     case Compiler::Msvc:
+         result.append("-fms-compatibility-version="_ba + msvcCompatVersion());
+@@ -403,9 +411,25 @@ QByteArrayList emulatedCompilerOptions(LanguageLevel level)
+         if (needsClangBuiltinIncludes())
+             appendClangBuiltinIncludes(&headerPaths);
+         break;
+-    case Compiler::Clang:
+-        headerPaths.append(gppInternalIncludePaths(compilerFromCMake(u"clang++"_s),
+-                                                   _compilerArguments));
++    case Compiler::Clang: {
++        // fix: qt.shiboken: x is specified in typesystem, but not defined. This could potentially lead to compilation errors.
++        // PySide requires that Qt headers are not -isystem
++        // https://bugreports.qt.io/browse/PYSIDE-787
++        const HeaderPaths clangPaths = gppInternalIncludePaths(compilerFromCMake(u"clang++"_s), _compilerArguments);
++        for (const HeaderPath &h : clangPaths) {
++            auto match = qtHeaderRegex.match(QString::fromUtf8(h.path));
++            if (!match.hasMatch()) {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found non-qt header: " << h.path;
++                // add using -isystem
++                headerPaths.append(h);
++            } else {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
++                headerPaths.append({h.path, HeaderType::Standard});
++            }
++        }
++    }
+         break;
+     case Compiler::Gpp: {
+         if (needsClangBuiltinIncludes())
+@@ -416,8 +440,20 @@ QByteArrayList emulatedCompilerOptions(LanguageLevel level)
+         const HeaderPaths gppPaths = gppInternalIncludePaths(compilerFromCMake(u"g++"_s),
+                                                              _compilerArguments);
+         for (const HeaderPath &h : gppPaths) {
+-            if (h.path.contains("c++") || h.path.contains("sysroot"))
++            // fix: qt.shiboken: x is specified in typesystem, but not defined. This could potentially lead to compilation errors.
++            // PySide requires that Qt headers are not -isystem
++            // https://bugreports.qt.io/browse/PYSIDE-787
++            auto match = qtHeaderRegex.match(QString::fromUtf8(h.path));
++            if (!match.hasMatch()) {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found non-qt header: " << h.path;
++                // add using -isystem
+                 headerPaths.append(h);
++            } else {
++                if (isNixDebug)
++                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
++                headerPaths.append({h.path, HeaderType::Standard});
++            }
+         }
+     }
+         break;
diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index c8c58bc2503d..e4f85d57adb9 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  fetchgit,
   llvmPackages,
   python,
+  shiboken6-generator,
   numpy,
   cmake,
-  autoPatchelfHook,
   stdenv,
 }:
 
@@ -14,32 +13,26 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6";
-  version = "6.10.0";
 
-  src = fetchgit {
-    url = "https://code.qt.io/pyside/pyside-setup.git";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zJV4rrqr2bzWFEG1CWOI+y6wbfQDvWAst6T3aSssj6M=";
-  };
+  inherit (shiboken6-generator) version src;
 
   sourceRoot = "${finalAttrs.src.name}/sources/shiboken6";
 
-  patches = [ ./fix-include-qt-headers.patch ];
-
   nativeBuildInputs = [
     cmake
-    (python.pythonOnBuildForHost.withPackages (ps: [ ps.setuptools ]))
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+    python.pkgs.ninja
+    (python.pythonOnBuildForHost.withPackages (ps: [
+      ps.packaging
+      ps.setuptools
+    ]))
+  ];
+
+  propagatedNativeBuildInputs = [
+    shiboken6-generator
+  ];
 
   buildInputs = [
-    llvmPackages.llvm
-    llvmPackages.libclang
     python.pkgs.qt6.qtbase
-    python.pkgs.ninja
-    python.pkgs.packaging
-    python.pkgs.setuptools
-    numpy
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     python.pkgs.qt6.darwinVersionInputs
@@ -48,6 +41,7 @@ stdenv'.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DBUILD_TESTS=OFF"
     "-DNUMPY_INCLUDE_DIR=${numpy.coreIncludeDir}"
+    "-Dis_pyside6_superproject_build=1"
   ];
 
   # We intentionally use single quotes around `${BASH}` since it expands from a CMake
@@ -65,14 +59,14 @@ stdenv'.mkDerivation (finalAttrs: {
   postInstall = ''
     cd ../../..
     chmod +w .
-    ${python.pythonOnBuildForHost.interpreter} setup.py egg_info --build-type=shiboken6
+    python3 setup.py egg_info --build-type=shiboken6
     cp -r shiboken6.egg-info $out/${python.sitePackages}/
   '';
 
   dontWrapQtApps = true;
 
   meta = {
-    description = "Generator for the pyside6 Qt bindings";
+    description = "Generator for the pyside6 Qt bindings - Python library";
     license = with lib.licenses; [
       lgpl3Only
       gpl2Only
@@ -82,6 +76,5 @@ stdenv'.mkDerivation (finalAttrs: {
     changelog = "https://code.qt.io/cgit/pyside/pyside-setup.git/tree/doc/changelogs/changes-${finalAttrs.version}?h=v${finalAttrs.version}";
     maintainers = [ ];
     platforms = lib.platforms.all;
-    mainProgram = "shiboken6";
   };
 })
diff --git a/pkgs/development/python-modules/shiboken6/fix-include-qt-headers.patch b/pkgs/development/python-modules/shiboken6/fix-include-qt-headers.patch
deleted file mode 100644
index c9b2d51a94df..000000000000
--- a/pkgs/development/python-modules/shiboken6/fix-include-qt-headers.patch
+++ /dev/null
@@ -1,76 +0,0 @@
---- a/ApiExtractor/clangparser/compilersupport.cpp
-+++ b/ApiExtractor/clangparser/compilersupport.cpp
-@@ -18,6 +18,7 @@
- #include <QtCore/qprocess.h>
- #include <QtCore/qstandardpaths.h>
- #include <QtCore/qstringlist.h>
-+#include <QtCore/qregularexpression.h>
- 
- #include <clang-c/Index.h>
- 
-@@ -638,6 +639,13 @@ QByteArrayList emulatedCompilerOptions(LanguageLevel level)
- {
-     QByteArrayList result;
-     HeaderPaths headerPaths;
-+
-+    bool isNixDebug = qgetenv("NIX_DEBUG").toInt() > 0;
-+    // examples:
-+    // /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-qtsensors-6.4.2-dev/include
-+    // /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx-qtbase-6.4.2-dev/include
-+    QRegularExpression qtHeaderRegex(uR"(/[0-9a-z]{32}-qt[a-z0-9]+-)"_s);
-+
-     switch (compiler()) {
-     case Compiler::Msvc:
-         result.append("-fms-compatibility-version="_ba + msvcCompatVersion());
-@@ -651,10 +659,27 @@ QByteArrayList emulatedCompilerOptions(LanguageLevel level)
-             appendClangBuiltinIncludes(&headerPaths);
-         break;
-     case Compiler::Clang:
--        headerPaths.append(gppInternalIncludePaths(compilerFromCMake(u"clang++"_s),
--                                                   _compilerArguments));
-+    {
-+        // fix: qt.shiboken: x is specified in typesystem, but not defined. This could potentially lead to compilation errors.
-+        // PySide requires that Qt headers are not -isystem
-+        // https://bugreports.qt.io/browse/PYSIDE-787
-+        const HeaderPaths clangPaths = gppInternalIncludePaths(compilerFromCMake(u"clang++"_s), _compilerArguments);
-+        for (const HeaderPath &h : clangPaths) {
-+            auto match = qtHeaderRegex.match(QString::fromUtf8(h.path));
-+            if (!match.hasMatch()) {
-+                if (isNixDebug)
-+                    qDebug() << "shiboken compilersupport.cpp: found non-qt header: " << h.path;
-+                // add using -isystem
-+                headerPaths.append(h);
-+            } else {
-+                if (isNixDebug)
-+                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
-+                headerPaths.append({h.path, HeaderType::Standard});
-+            }
-+        }
-         result.append(noStandardIncludeOption());
-         break;
-+    }
-     case Compiler::Gpp:
-         if (needsClangBuiltinIncludes())
-             appendClangBuiltinIncludes(&headerPaths);
-@@ -664,8 +689,20 @@ QByteArrayList emulatedCompilerOptions(LanguageLevel level)
-         const HeaderPaths gppPaths = gppInternalIncludePaths(compilerFromCMake(u"g++"_s),
-                                                              _compilerArguments);
-         for (const HeaderPath &h : gppPaths) {
--            if (h.path.contains("c++") || h.path.contains("sysroot"))
-+            // fix: qt.shiboken: x is specified in typesystem, but not defined. This could potentially lead to compilation errors.
-+            // PySide requires that Qt headers are not -isystem
-+            // https://bugreports.qt.io/browse/PYSIDE-787
-+            auto match = qtHeaderRegex.match(QString::fromUtf8(h.path));
-+            if (!match.hasMatch()) {
-+                if (isNixDebug)
-+                    qDebug() << "shiboken compilersupport.cpp: found non-qt header: " << h.path;
-+                // add using -isystem
-                 headerPaths.append(h);
-+            } else {
-+                if (isNixDebug)
-+                    qDebug() << "shiboken compilersupport.cpp: found qt header: " << h.path;
-+                headerPaths.append({h.path, HeaderType::Standard});
-+            }
-         }
-         break;
-     }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94e68e34e589..fdbfb9e4275b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17556,6 +17556,10 @@ self: super: with self; {
     callPackage ../development/python-modules/shiboken6 { inherit (pkgs) cmake llvmPackages; }
   );
 
+  shiboken6-generator = toPythonModule (
+    callPackage ../development/python-modules/shiboken6-generator { inherit (pkgs) cmake llvmPackages; }
+  );
+
   shimmy = callPackage ../development/python-modules/shimmy { };
 
   shiny = callPackage ../development/python-modules/shiny { };
