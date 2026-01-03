From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] qtcreator: move to by-name
Date: Sat, 03 Jan 2026 01:41:55 +0000
Message-ID: <476463.patch.2dc0ec1cd338@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/2dc0ec1cd338bcb21ae4a9f847bc3ade5c154581
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtcreator/package.nix         | 137 ++++++++++++++++
 pkgs/by-name/qt/qtcreator/with-plugins.nix    |  23 +++
 pkgs/development/tools/qtcreator/default.nix  | 151 ------------------
 .../tools/qtcreator/with-plugins.nix          |  23 ---
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 160 insertions(+), 179 deletions(-)
 create mode 100644 pkgs/by-name/qt/qtcreator/package.nix
 create mode 100644 pkgs/by-name/qt/qtcreator/with-plugins.nix
 delete mode 100644 pkgs/development/tools/qtcreator/default.nix
 delete mode 100644 pkgs/development/tools/qtcreator/with-plugins.nix

diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
new file mode 100644
index 000000000000..674e9e6a076e
--- /dev/null
+++ b/pkgs/by-name/qt/qtcreator/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  fetchurl,
+  cmake,
+  pkg-config,
+  ninja,
+  go,
+  python3,
+  qt6,
+  yaml-cpp,
+  litehtml,
+  libsecret,
+  gumbo,
+  llvmPackages_21,
+  stdenv' ? llvmPackages_21.stdenv,
+  rustc-demangle,
+  elfutils,
+  perf,
+  callPackage,
+  buildGoModule,
+}:
+let
+  pname = "qtcreator";
+  version = "18.0.1";
+  src = fetchurl {
+    url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
+    hash = "sha256-aQQ2lGfefL4swAk/K8LTfZ6NtNKqXTKblyraXrFzy1E=";
+  };
+  goModules =
+    (buildGoModule {
+      pname = "gocmdbridge";
+      version = "1.0.0";
+      inherit src;
+      vendorHash = "sha256-PUMQdVlf6evLjzs263SAecIA3aMuMbjIr1xEztiwmro=";
+      setSourceRoot = ''
+        sourceRoot=$(echo */src/libs/gocmdbridge/server)
+      '';
+    }).goModules;
+in
+stdenv'.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    (qt6.qttools.override { withClang = true; })
+    qt6.wrapQtAppsHook
+    python3
+    ninja
+    go
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdoc
+    qt6.qtsvg
+    qt6.qtquick3d
+    qt6.qtwebengine
+    qt6.qtwayland
+    qt6.qtserialport
+    qt6.qtshadertools
+    qt6.qt5compat
+    qt6.qtdeclarative
+    qt6.qtquicktimeline
+    yaml-cpp
+    litehtml
+    libsecret
+    gumbo
+    llvmPackages_21.libclang
+    llvmPackages_21.llvm
+    rustc-demangle
+    elfutils
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  cmakeFlags = [
+    # workaround for missing CMAKE_INSTALL_DATAROOTDIR
+    # in pkgs/development/tools/build-managers/cmake/setup-hook.sh
+    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
+    # qtdeclarative in nixpkgs does not provide qmlsc
+    # fix can't find Qt6QmlCompilerPlusPrivate
+    (lib.cmakeBool "QT_NO_FIND_QMLSC" true)
+    (lib.cmakeBool "WITH_DOCS" true)
+    (lib.cmakeBool "BUILD_DEVELOPER_DOCS" true)
+    (lib.cmakeBool "BUILD_QBS" false)
+    (lib.cmakeBool "QTC_CLANG_BUILDMODE_MATCH" true)
+    (lib.cmakeBool "CLANGTOOLING_LINK_CLANG_DYLIB" true)
+    (lib.cmakeBool "CMDBRIDGE_BUILD_VENDOR_MODE" true)
+  ];
+
+  preConfigure = ''
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH="$TMPDIR/go"
+    cp -r --reflink=auto ${goModules} src/libs/gocmdbridge/server/vendor
+  '';
+
+  qtWrapperArgs = [
+    "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
+  ];
+
+  postInstall = ''
+    # Small hack to set-up right prefix in cmake modules for header files
+    cmake . $cmakeFlags -DCMAKE_INSTALL_PREFIX="''${!outputDev}"
+
+    cmake --install . --prefix "''${!outputDev}" --component Devel
+  '';
+
+  # Remove prefix from the QtC config to make sane output path for 3rd-party plug-ins.
+  postFixup = ''
+    substituteInPlace ''${!outputDev}/lib/cmake/QtCreator/QtCreatorConfig.cmake --replace "$out/" ""
+  '';
+
+  passthru = {
+    withPackages = callPackage ./with-plugins.nix { };
+  };
+
+  meta = {
+    description = "Cross-platform IDE tailored to the needs of Qt developers";
+    longDescription = ''
+      Qt Creator is a cross-platform IDE (integrated development environment)
+      tailored to the needs of Qt developers. It includes features such as an
+      advanced code editor, a visual debugger and a GUI designer.
+    '';
+    homepage = "https://wiki.qt.io/Qt_Creator";
+    license = lib.licenses.gpl3Only; # annotated with The Qt Company GPL Exception 1.0
+    maintainers = with lib.maintainers; [
+      wineee
+      zatm8
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "qtcreator";
+  };
+}
diff --git a/pkgs/by-name/qt/qtcreator/with-plugins.nix b/pkgs/by-name/qt/qtcreator/with-plugins.nix
new file mode 100644
index 000000000000..6aa7b5f7d76b
--- /dev/null
+++ b/pkgs/by-name/qt/qtcreator/with-plugins.nix
@@ -0,0 +1,23 @@
+{
+  pkgs,
+  lib,
+  qtcreator,
+  ...
+}:
+f:
+let
+  plugins_arg = builtins.foldl' (
+    acc: val: acc + "-pluginpath ${val.outPath}/lib/qtcreator/plugins/"
+  ) "" f;
+  qtcreator_runner = pkgs.writeShellScriptBin "qtcreator" ''
+    exec ${lib.getExe qtcreator} ${plugins_arg} "$@"
+  '';
+in
+pkgs.symlinkJoin {
+  inherit (qtcreator) version meta;
+  name = "qtcreator-with-plugins";
+  paths = [
+    qtcreator_runner
+    qtcreator
+  ];
+}
diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
deleted file mode 100644
index ca44d1d9e78b..000000000000
--- a/pkgs/development/tools/qtcreator/default.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  pkg-config,
-  ninja,
-  go,
-  python3,
-  qtbase,
-  qt5compat,
-  qtdeclarative,
-  qtdoc,
-  qtquick3d,
-  qtquicktimeline,
-  qtserialport,
-  qtsvg,
-  qttools,
-  qtwebengine,
-  qtwayland,
-  qtshadertools,
-  wrapQtAppsHook,
-  yaml-cpp,
-  litehtml,
-  libsecret,
-  gumbo,
-  llvmPackages,
-  rustc-demangle,
-  elfutils,
-  perf,
-  callPackage,
-  buildGoModule,
-}:
-let
-  pname = "qtcreator";
-  version = "18.0.1";
-  src = fetchurl {
-    url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-aQQ2lGfefL4swAk/K8LTfZ6NtNKqXTKblyraXrFzy1E=";
-  };
-  goModules =
-    (buildGoModule {
-      pname = "gocmdbridge";
-      version = "1.0.0";
-      inherit src;
-      vendorHash = "sha256-PUMQdVlf6evLjzs263SAecIA3aMuMbjIr1xEztiwmro=";
-      setSourceRoot = ''
-        sourceRoot=$(echo */src/libs/gocmdbridge/server)
-      '';
-    }).goModules;
-in
-stdenv.mkDerivation {
-  inherit pname;
-  inherit version;
-  inherit src;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    (qttools.override { withClang = true; })
-    wrapQtAppsHook
-    python3
-    ninja
-    go
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdoc
-    qtsvg
-    qtquick3d
-    qtwebengine
-    qtwayland
-    qtserialport
-    qtshadertools
-    qt5compat
-    qtdeclarative
-    qtquicktimeline
-    yaml-cpp
-    litehtml
-    libsecret
-    gumbo
-    llvmPackages.libclang
-    llvmPackages.llvm
-    rustc-demangle
-    elfutils
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  cmakeFlags = [
-    # workaround for missing CMAKE_INSTALL_DATAROOTDIR
-    # in pkgs/development/tools/build-managers/cmake/setup-hook.sh
-    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
-    # qtdeclarative in nixpkgs does not provide qmlsc
-    # fix can't find Qt6QmlCompilerPlusPrivate
-    (lib.cmakeBool "QT_NO_FIND_QMLSC" true)
-    (lib.cmakeBool "WITH_DOCS" true)
-    (lib.cmakeBool "BUILD_DEVELOPER_DOCS" true)
-    (lib.cmakeBool "BUILD_QBS" false)
-    (lib.cmakeBool "QTC_CLANG_BUILDMODE_MATCH" true)
-    (lib.cmakeBool "CLANGTOOLING_LINK_CLANG_DYLIB" true)
-    (lib.cmakeBool "CMDBRIDGE_BUILD_VENDOR_MODE" true)
-  ];
-
-  preConfigure = ''
-    export GOCACHE=$TMPDIR/go-cache
-    export GOPATH="$TMPDIR/go"
-    cp -r --reflink=auto ${goModules} src/libs/gocmdbridge/server/vendor
-  '';
-
-  qtWrapperArgs = [
-    "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
-  ];
-
-  postInstall = ''
-    # Small hack to set-up right prefix in cmake modules for header files
-    cmake . $cmakeFlags -DCMAKE_INSTALL_PREFIX="''${!outputDev}"
-
-    cmake --install . --prefix "''${!outputDev}" --component Devel
-  '';
-
-  # Remove prefix from the QtC config to make sane output path for 3rd-party plug-ins.
-  postFixup = ''
-    substituteInPlace ''${!outputDev}/lib/cmake/QtCreator/QtCreatorConfig.cmake --replace "$out/" ""
-  '';
-
-  passthru = {
-    withPackages = callPackage ./with-plugins.nix { };
-  };
-
-  meta = {
-    description = "Cross-platform IDE tailored to the needs of Qt developers";
-    longDescription = ''
-      Qt Creator is a cross-platform IDE (integrated development environment)
-      tailored to the needs of Qt developers. It includes features such as an
-      advanced code editor, a visual debugger and a GUI designer.
-    '';
-    homepage = "https://wiki.qt.io/Qt_Creator";
-    license = lib.licenses.gpl3Only; # annotated with The Qt Company GPL Exception 1.0
-    maintainers = with lib.maintainers; [
-      wineee
-      zatm8
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "qtcreator";
-  };
-}
diff --git a/pkgs/development/tools/qtcreator/with-plugins.nix b/pkgs/development/tools/qtcreator/with-plugins.nix
deleted file mode 100644
index 6aa7b5f7d76b..000000000000
--- a/pkgs/development/tools/qtcreator/with-plugins.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  pkgs,
-  lib,
-  qtcreator,
-  ...
-}:
-f:
-let
-  plugins_arg = builtins.foldl' (
-    acc: val: acc + "-pluginpath ${val.outPath}/lib/qtcreator/plugins/"
-  ) "" f;
-  qtcreator_runner = pkgs.writeShellScriptBin "qtcreator" ''
-    exec ${lib.getExe qtcreator} ${plugins_arg} "$@"
-  '';
-in
-pkgs.symlinkJoin {
-  inherit (qtcreator) version meta;
-  name = "qtcreator-with-plugins";
-  paths = [
-    qtcreator_runner
-    qtcreator
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97bd1be46156..2e17f9171466 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6207,11 +6207,6 @@ with pkgs;
 
   pycritty = with python3Packages; toPythonApplication pycritty;
 
-  qtcreator = qt6Packages.callPackage ../development/tools/qtcreator {
-    llvmPackages = llvmPackages_21;
-    stdenv = llvmPackages_21.stdenv;
-  };
-
   qxmledit = libsForQt5.callPackage ../applications/editors/qxmledit { };
 
   radare2 = callPackage ../development/tools/analysis/radare2 (
