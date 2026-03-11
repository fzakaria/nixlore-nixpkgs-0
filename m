From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lomiri.buteo-syncfw-qml: init at 0.3.1
Date: Wed, 11 Mar 2026 14:04:38 +0000
Message-ID: <498884.patch.9340a8521ddb@nixpkgs.nixlore.dev>
In-Reply-To: <498884@nixpkgs.nixlore.dev>
References: <498884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498884/commits/9340a8521ddb37f6e90f8a85b9cda37aca16efd0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri/qml/buteo-syncfw-qml/default.nix   | 84 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/qml/buteo-syncfw-qml/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index fda0ef24c3f6..3c97b6dd0ce7 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -51,6 +51,7 @@ let
       u1db-qt = callPackage ./development/u1db-qt { };
 
       #### QML / QML-related
+      buteo-syncfw-qml = callPackage ./qml/buteo-syncfw-qml { };
       lomiri-action-api = callPackage ./qml/lomiri-action-api { };
       lomiri-notifications = callPackage ./qml/lomiri-notifications { };
       lomiri-push-qml = callPackage ./qml/lomiri-push-qml { };
diff --git a/pkgs/desktops/lomiri/qml/buteo-syncfw-qml/default.nix b/pkgs/desktops/lomiri/qml/buteo-syncfw-qml/default.nix
new file mode 100644
index 000000000000..06dc79a43027
--- /dev/null
+++ b/pkgs/desktops/lomiri/qml/buteo-syncfw-qml/default.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  cmake,
+  dbus-test-runner,
+  pkg-config,
+  python3,
+  qtbase,
+  qtdeclarative,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "buteo-syncfw-qml";
+  version = "0.3.1";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/buteo-syncfw-qml";
+    tag = finalAttrs.version;
+    hash = "sha256-1LeKV4hwaqOsEbTGkuWsfXpo7p1hxWzaEUglC3TbOY0=";
+  };
+
+  postPatch = ''
+    substituteInPlace Buteo/CMakeLists.txt \
+      --replace-fail 'qmake -query QT_INSTALL_QML' 'echo "''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"'
+
+    substituteInPlace tests/qml/CMakeLists.txt \
+      --replace-fail 'NO_DEFAULT_PATH' ""
+  ''
+  + lib.optionalString finalAttrs.finalPackage.doCheck ''
+    patchShebangs tests/qml/buteo-syncfw.py
+  ''
+  + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_subdirectory(tests)' 'message(NOTICE "Tests are being skipped")'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    qtbase
+    qtdeclarative
+  ];
+
+  nativeCheckInputs = [
+    dbus-test-runner
+    (python3.withPackages (
+      ps: with ps; [
+        dbus-python
+        pygobject3
+      ]
+    ))
+    qtdeclarative # qmltestrunner
+  ];
+
+  # QML module
+  dontWrapQtApps = true;
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck = ''
+    export QT_PLUGIN_PATH=${lib.makeSearchPath qtbase.qtPluginPrefix [ qtbase ]}
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "QML bindings for the Buteo sync framework";
+    homepage = "https://gitlab.com/ubports/development/core/buteo-syncfw-qml";
+    changelog = "https://gitlab.com/ubports/development/core/buteo-syncfw-qml/-/blob/${
+      if (finalAttrs.src.tag != null) then finalAttrs.src.tag else finalAttrs.src.rev
+    }/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    teams = [ lib.teams.lomiri ];
+    platforms = lib.platforms.unix;
+  };
+})
