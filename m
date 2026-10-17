From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtpim: init at 6.12.0-beta1-unstable-2026-07-06
Date: Sat, 17 Oct 2026 18:11:50 +0000
Message-ID: <575347.patch.c1cda5e60696@nixpkgs.nixlore.dev>
In-Reply-To: <575347@nixpkgs.nixlore.dev>
References: <575347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575347/commits/c1cda5e60696888610a8d52b23f8bea207b638b6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think they plan on adding this to their release cycle, so this doesn't use the srcs mechanism
and has its own passthru.updateScript entry.
---
 pkgs/development/libraries/qt-6/default.nix   |   1 +
 .../libraries/qt-6/modules/qtpim.nix          | 146 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtpim.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 6f1489005a12..e3e5a22e6079 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -93,6 +93,7 @@ let
       };
       qtmqtt = callPackage ./modules/qtmqtt.nix { };
       qtnetworkauth = callPackage ./modules/qtnetworkauth.nix { };
+      qtpim = callPackage ./modules/qtpim.nix { };
       qtpositioning = callPackage ./modules/qtpositioning.nix { };
       qtsensors = callPackage ./modules/qtsensors.nix { };
       qtserialbus = callPackage ./modules/qtserialbus.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtpim.nix b/pkgs/development/libraries/qt-6/modules/qtpim.nix
new file mode 100644
index 000000000000..f8293c7c3784
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtpim.nix
@@ -0,0 +1,146 @@
+{
+  qtModule,
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchDebianPatch,
+  testers,
+  unstableGitUpdater,
+  qtbase,
+  qtdeclarative,
+}:
+
+let
+  sharedCmakePkgconfigModules = [
+    "Qt6Contacts"
+    "Qt6Organizer"
+    "Qt6VersitOrganizer"
+    "Qt6Versit"
+  ];
+
+  pkg = qtModule rec {
+    pname = "qtpim";
+
+    # qtpim has no official releases
+    version = "6.12.0-beta1-unstable-2026-07-06";
+    src = fetchFromGitHub {
+      owner = "qt";
+      repo = "qtpim";
+      rev = "d03b5f636cd109848eacd8742f972b141805f365";
+      hash = "sha256-AekhLGv8IOaC4cB1sVmorwiEkj1+fBPpQEMu17S3mNo=";
+      name = "qtpim-src-${version}";
+    };
+
+    patches = [
+      # Some tests use multi-byte integral constants, reinterpret them as char arrays, and pass them into the library.
+      # Library then uses that data in its logs, and the tests look for these bytes in LE order.
+      # Use qToLittleEndian calls before reinterpretation to ensure LE order appears in logs.
+      (fetchDebianPatch {
+        pname = "qt6-pim";
+        version = "6.12.0~beta1+dfsg";
+        debianRevision = "3";
+        patch = "0024-Make-the-tests-pass-on-big-endian-systems.patch";
+        hash = "sha256-hogUXyPXjGE0q53PWOjiQbQ2YzOsvrJ7mo9djGIbjVQ=";
+      })
+    ];
+
+    # Avoid test plugins getting installed
+    postPatch = ''
+      substituteInPlace \
+        tests/auto/contacts/qcontactasync/maliciousplugin/CMakeLists.txt \
+        tests/auto/contacts/qcontactmanagerplugins/dummyplugincopy/CMakeLists.txt \
+        tests/auto/contacts/qcontactmanagerplugins/dummyplugin/CMakeLists.txt \
+        tests/auto/contacts/qcontactmanagerplugins/dummyotherplugin/CMakeLists.txt \
+        tests/auto/organizer/qorganizeritemasync/maliciousplugin/CMakeLists.txt \
+        tests/auto/versit/qversitcontactplugins/plugin1/CMakeLists.txt \
+        tests/auto/versit/qversitcontactplugins/plugin2/CMakeLists.txt \
+        tests/auto/versit/qversitcontactplugins/plugin3/CMakeLists.txt \
+        tests/auto/versit/qversitcontactplugins/plugin4/CMakeLists.txt \
+        tests/auto/versit/qversitcontactplugins/plugin5/CMakeLists.txt \
+        --replace-fail \
+          'TEST_PLUGIN' \
+          'TEST_PLUGIN SKIP_INSTALL'
+    '';
+
+    propagatedBuildInputs = [
+      qtbase
+      qtdeclarative
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeBool "QT_BUILD_TESTS" doCheck)
+    ];
+
+    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+    # Expects everything to be installed into qtbase
+    preCheck = ''
+      export QML2_IMPORT_PATH=${
+        lib.makeSearchPathOutput "bin" qtbase.qtQmlPrefix [ qtdeclarative ]
+      }:$PWD/${qtbase.qtQmlPrefix}
+    '';
+
+    # Ensure no test plugin snuck its way into the output
+    postFixup = ''
+      readarray -d "" testPlugins < <(find $out/${qtbase.qtPluginPrefix} -type f -and -not -name 'libqt*.so' -print0)
+      if [ ''${#testPlugins[@]} -ne 0 ]; then
+        echo "!!! Found test plugins in output !!!"
+        echo "Some of them test malicious plugin behaviour, so we don't want to have them in the final output."
+        echo "Make sure these libraries get marked with SKIP_INSTALL in CMake code:"
+        for testPlugin in "''${testPlugins[@]}"; do
+          echo "- $testPlugin"
+        done
+        exit 1
+      fi
+    '';
+
+    env = {
+      # Sorting tests misbehave on LANG=C
+      LANG = "en_US.UTF-8";
+
+      # Otherwise QML tests fail to load xcb. Test macros from qtbase override QT_PLUGIN_PATH, so can't add qtbase path.
+      QT_QPA_PLATFORM = "minimal";
+    };
+
+    passthru = {
+      updateScript = unstableGitUpdater {
+        tagPrefix = "v";
+      };
+    };
+
+    meta = {
+      # Upstream Qt6 revival is due to usage in Lomiri stack
+      teams = [ lib.teams.lomiri ];
+
+      cmakeConfigModules = lib.lists.concatMap (module: [
+        module
+        "${module}Private"
+      ]) sharedCmakePkgconfigModules;
+
+      pkgConfigModules =
+        sharedCmakePkgconfigModules
+        # Unsure if these are supposed to be exposed, but they're there...
+        # CMake finding of them fails, needs _qt_internal_should_include_targets function from qtbase
+        ++ [
+          "Qt6declarative_contacts"
+          "Qt6declarative_organizer"
+        ];
+    };
+  };
+in
+pkg
+// {
+  passthru = pkg.passthru // {
+    tests = (pkg.passthru.tests or { }) // {
+      cmake = testers.hasCmakeConfigModules {
+        package = pkg;
+        versionCheck = false;
+      };
+
+      pkg-config = testers.hasPkgConfigModules {
+        package = pkg;
+        versionCheck = false;
+      };
+    };
+  };
+}
