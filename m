From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.{lomiri-system-settings-unwrapped,lomiri-system-settings}: 1.4.0 -> 1.5.0
Date: Mon, 26 Oct 2026 21:09:33 +0000
Message-ID: <579393.patch.0f72d34aa637@nixpkgs.nixlore.dev>
In-Reply-To: <579393@nixpkgs.nixlore.dev>
References: <579393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579393/commits/0f72d34aa6372d10e0bb1ce896c94f780fea114e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-system-settings.nix        | 24 +++---
 .../2000-Support-wrapping-for-Nixpkgs.patch   | 56 ++++++-------
 .../lomiri-system-settings/default.nix        | 78 +++++++++++--------
 .../lomiri-system-settings/wrapper.nix        |  2 +
 4 files changed, 88 insertions(+), 72 deletions(-)

diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index 872309c6401a..d59c3741ff75 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -64,54 +64,54 @@
         {
           name = "appearance";
           type = "internal";
-          element = "Background image|blur effects";
+          element = "Global theme|dark mode|Visual effects|blur effects|Background image";
         }
         {
           name = "desktop";
           type = "internal";
-          element = "workspaces|Icon size";
+          element = "workspaces|Icon size|Side stage|Indicator menu";
         }
         {
           name = "sound";
           type = "internal";
-          element = "Silent Mode|Message sound";
+          element = "Silent Mode|Message sound|Vibrate|Calendar reminder sound|Calendar sound";
         }
         {
           name = "language";
           type = "internal";
-          element = "Display language|External keyboard";
+          element = "Display language|External keyboard|Spell checking|Auto correction|Word suggestions";
         }
         {
           name = "notification";
           type = "internal";
-          element = "Apps that notify";
+          element = "alert you|notification bubbles|Apps that notify";
         }
         {
           name = "gestures";
           type = "internal";
-          element = "Edge drag";
+          element = "Edge drag|Screenshot editor|editing screenshots";
         }
 
         # System
         {
           name = "printing";
           type = "internal";
-          element = "Configured printers|no printers configured";
+          element = "Configured printers|pdf";
         }
         {
-          name = "mouse";
+          name = "timedate";
           type = "internal";
-          element = "Cursor speed|Wheel scrolling speed";
+          element = "Set the time and date|Time zone|week numbers";
         }
         {
-          name = "timedate";
+          name = "mouse";
           type = "internal";
-          element = "Time zone|Set the time and date";
+          element = "Cursor speed|Wheel scrolling speed|Primary button";
         }
         {
           name = "security-privacy";
           type = "internal";
-          element = "Locking|unlocking|permissions";
+          element = "Locking|unlocking|Location|permissions";
         }
       ];
     in
diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/2000-Support-wrapping-for-Nixpkgs.patch b/pkgs/desktops/lomiri/applications/lomiri-system-settings/2000-Support-wrapping-for-Nixpkgs.patch
index e3cd50afb13a..23bce449ae9e 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/2000-Support-wrapping-for-Nixpkgs.patch
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/2000-Support-wrapping-for-Nixpkgs.patch
@@ -87,10 +87,10 @@ index 0f5133ce..e2f0bf84 100644
          searchPaths.append(dir.entryInfoList());
      }
 diff --git a/src/plugin.cpp b/src/plugin.cpp
-index 133821af..6a1a152c 100644
+index 133821af..0bcdf384 100644
 --- a/src/plugin.cpp
 +++ b/src/plugin.cpp
-@@ -36,9 +36,16 @@
+@@ -36,9 +36,20 @@
  #include <LomiriSystemSettings/ItemBase>
  #include <LomiriSystemSettings/PluginInterface>
  
@@ -101,14 +101,18 @@ index 133821af..6a1a152c 100644
 -static const QLatin1String pluginModuleDir{PLUGIN_MODULE_DIR};
 +const QLatin1String getWrapperPrefix()
 +{
-+    const QLatin1String pluginWrapperPrefix {qEnvironmentVariableIsSet("NIX_LSS_PREFIX") ? qgetenv("NIX_LSS_PREFIX") : NIX_FALLBACK_PREFIX};
++    const QLatin1String pluginWrapperPrefix {
++        qEnvironmentVariableIsSet("NIX_LSS_PREFIX")
++        ? qgetenv("NIX_LSS_PREFIX")
++        : NIX_FALLBACK_PREFIX
++    };
 +    return pluginWrapperPrefix;
 +}
 +static const QLatin1String pluginModuleDirRelative{NIX_PLUGIN_MODULE_DIR_RELATIVE};
  static const QLatin1String pluginQmlDir{QML_DIR};
  
  namespace LomiriSystemSettings {
-@@ -89,6 +96,11 @@ PluginPrivate::PluginPrivate(Plugin *q, const QFileInfo &manifest):
+@@ -89,6 +100,11 @@ PluginPrivate::PluginPrivate(Plugin *q, const QFileInfo &manifest):
  
      m_data = json.toVariant().toMap();
      m_dataPath = manifest.absolutePath();
@@ -120,7 +124,7 @@ index 133821af..6a1a152c 100644
  }
  
  bool PluginPrivate::ensureLoaded() const
-@@ -110,8 +122,11 @@ bool PluginPrivate::ensureLoaded() const
+@@ -110,8 +126,11 @@ bool PluginPrivate::ensureLoaded() const
          ctx->contextProperty("mountPoint").value<QByteArray>() :
          "";
  
@@ -134,34 +138,34 @@ index 133821af..6a1a152c 100644
      m_loader.setFileName(name);
      if (Q_UNLIKELY(!m_loader.load())) {
 diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
-index c10b2e2d..a998b641 100644
+index 09ce558b..2a7fb888 100644
 --- a/tests/CMakeLists.txt
 +++ b/tests/CMakeLists.txt
-@@ -9,13 +9,23 @@ include_directories(
- set(XVFB_CMD xvfb-run -a -s "-screen 0 640x480x24")
+@@ -10,6 +10,12 @@ function(add_qml_test qmlfile)
+     )
+ endfunction()
  
- add_definitions(-DI18N_DOMAIN="lomiri-system-settings")
--add_definitions(-DPLUGIN_PRIVATE_MODULE_DIR="${PLUGIN_PRIVATE_MODULE_DIR}")
--add_definitions(-DPLUGIN_MODULE_DIR="${CMAKE_CURRENT_BINARY_DIR}")
-+
-+add_definitions(-DNIX_FALLBACK_PREFIX="${CMAKE_CURRENT_BINARY_DIR}")
-+
 +add_definitions(-DI18N_DIRECTORY=do_not_use_me)
-+add_definitions(-DNIX_I18N_DIRECTORY_RELATIVE="")
 +add_definitions(-DPLUGIN_PRIVATE_MODULE_DIR=do_not_use_me)
-+add_definitions(-DNIX_PLUGIN_PRIVATE_MODULE_DIR_RELATIVE="")
 +add_definitions(-DPLUGIN_MODULE_DIR=do_not_use_me)
-+add_definitions(-DNIX_PLUGIN_MODULE_DIR_RELATIVE="")
 +add_definitions(-DPLUGIN_MANIFEST_DIR=do_not_use_me)
-+add_definitions(-DNIX_PLUGIN_MANIFEST_DIR_RELATIVE="../../tests/data")
 +add_definitions(-DPLUGIN_QML_DIR=do_not_use_me)
-+add_definitions(-DNIX_PLUGIN_QML_DIR_RELATIVE="")
 +
- add_definitions(-DMANIFEST_DIR="data")
--add_definitions(-DPLUGIN_MANIFEST_DIR="${CMAKE_CURRENT_SOURCE_DIR}/data")
- add_definitions(-DQML_TEST_DIR="${CMAKE_CURRENT_SOURCE_DIR}")
- add_definitions(-DQML_DIR="${CMAKE_CURRENT_BINARY_DIR}")
--add_definitions(-DPLUGIN_QML_DIR="${CMAKE_CURRENT_BINARY_DIR}")
- add_definitions(-DSYSTEM_IMAGE_DBUS_TEMPLATE="${CMAKE_SOURCE_DIR}/tests/autopilot/lomiri_system_settings/tests/systemimage.py")
+ add_subdirectory(mocks)
  
- add_library(test-plugin SHARED test-plugin.cpp test-plugin.h)
+ add_subdirectory(arguments)
+diff --git a/tests/plugin_manager/CMakeLists.txt b/tests/plugin_manager/CMakeLists.txt
+index 6f843986..9e22eefa 100644
+--- a/tests/plugin_manager/CMakeLists.txt
++++ b/tests/plugin_manager/CMakeLists.txt
+@@ -21,7 +21,9 @@ target_include_directories(tst_plugins PRIVATE
+ )
+ target_compile_definitions(tst_plugins PRIVATE
+     MANIFEST_DIR="data"
+-    PLUGIN_MODULE_DIR="${CMAKE_CURRENT_BINARY_DIR}"
++    NIX_FALLBACK_PREFIX="${CMAKE_CURRENT_BINARY_DIR}"
++    NIX_I18N_DIRECTORY_RELATIVE=""
++    NIX_PLUGIN_MODULE_DIR_RELATIVE=""
+     QML_DIR="${CMAKE_CURRENT_BINARY_DIR}")
+ target_link_libraries(tst_plugins Qt::Core Qt::Qml Qt::Test LomiriSystemSettings ${GLIB_LDFLAGS})
+ add_test(tst_plugins tst_plugins)
diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
index b258d7cf2ba3..10dbf05e9306 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  fetchpatch,
   gitUpdater,
   testers,
   accountsservice,
@@ -48,15 +47,25 @@
   xvfb-run,
 }:
 
+let
+  qtQmlPaths = lib.makeSearchPathOutput "bin" qtbase.qtQmlPrefix (
+    [
+      qtdeclarative
+      lomiri-ui-toolkit
+      lomiri-settings-components
+    ]
+    ++ lomiri-ui-toolkit.propagatedBuildInputs
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-system-settings-unwrapped";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-system-settings";
     tag = finalAttrs.version;
-    hash = "sha256-tFdAWPoMJlkKXaWg4H/pv2VJGCutprcjL4CyBSRPXeI=";
+    hash = "sha256-pPczShoVwEoAga/tT6WQV5EjU+SWDraWOYFNKumDxoY=";
   };
 
   outputs = [
@@ -65,49 +74,58 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Remove when version > 1.4.0
-    (fetchpatch {
-      name = "0001-lomiri-system-settings-Avoid-UB-when-VARIANT_ID-is-not-set.patch";
-      url = "https://gitlab.com/ubports/development/core/lomiri-system-settings/-/commit/78b462aed589213e7a26064ec1bd27d201bb8f04.patch";
-      hash = "sha256-Xb6x/AlL+m8qD29bHeiU20Je2GeHzybcUprPLQuh8fk=";
-    })
-
     ./2000-Support-wrapping-for-Nixpkgs.patch
   ];
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "\''${CMAKE_INSTALL_LIBDIR}/qt5/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"
+      --replace-fail \
+        "\''${CMAKE_INSTALL_LIBDIR}/qt5/qml" \
+        "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"
   ''
   # Port from lomiri-keyboard to maliit-keyboard
   + ''
-    substituteInPlace plugins/language/{PageComponent,SpellChecking,ThemeValues}.qml plugins/language/onscreenkeyboard-plugin.cpp plugins/sound/PageComponent.qml \
-      --replace-fail 'com.lomiri.keyboard.maliit' 'org.maliit.keyboard.maliit'
+    substituteInPlace \
+      plugins/language/{PageComponent,SpellChecking,ThemeValues}.qml \
+      plugins/language/onscreenkeyboard-plugin.cpp \
+      plugins/sound/PageComponent.qml \
+      --replace-fail \
+        'com.lomiri.keyboard.maliit' 'org.maliit.keyboard.maliit'
   ''
   # Gets list of available localisations from current system, but later drops any language that doesn't cover LSS
   # So just give it its own prefix
   + ''
     substituteInPlace plugins/language/language-plugin.cpp \
-      --replace-fail '/usr/share/locale' '${placeholder "out"}/share/locale'
+      --replace-fail \
+        '/usr/share/locale' \
+        '${placeholder "out"}/share/locale'
   ''
   # Decide which entries should be visible based on the current system
   + ''
     substituteInPlace plugins/*/*.settings \
-      --replace-warn '/etc' '/run/current-system/sw/etc'
+      --replace-warn \
+        '/etc' \
+        '/run/current-system/sw/etc'
   ''
   # Don't use absolute paths in desktop file
   + ''
     substituteInPlace lomiri-system-settings.desktop.in.in \
-      --replace-fail 'Icon=@SETTINGS_SHARE_DIR@/system-settings.svg' 'Icon=lomiri-system-settings' \
-      --replace-fail 'X-Lomiri-Splash-Image=@SETTINGS_SHARE_DIR@/system-settings-app-splash.svg' 'X-Lomiri-Splash-Image=lomiri-app-launch/splash/lomiri-system-settings.svg'
+      --replace-fail \
+        'Icon=@SETTINGS_SHARE_DIR@/system-settings.svg' \
+        'Icon=lomiri-system-settings' \
+      --replace-fail \
+        'X-Lomiri-Splash-Image=@SETTINGS_SHARE_DIR@/system-settings-app-splash.svg' \
+        'X-Lomiri-Splash-Image=lomiri-app-launch/splash/lomiri-system-settings.svg'
   ''
-  # https://gitlab.com/ubports/development/core/lomiri-system-settings/-/merge_requests/547
-  # Remove when version > 1.4.0
+  # Include our QML2_IMPORT_PATH
   + ''
-    substituteInPlace plugins/printing/CMakeLists.txt \
-      --replace-fail 'GLIB_LD_FLAGS' 'GLIB_LDFLAGS'
+    substituteInPlace tests/CMakeLists.txt \
+      --replace-fail \
+        'QML2_IMPORT_PATH=''${dir}:''${CMAKE_BINARY_DIR}/plugins:''${CMAKE_BINARY_DIR}/tests/mocks' \
+        'QML2_IMPORT_PATH=''${dir}:''${CMAKE_BINARY_DIR}/plugins:''${CMAKE_BINARY_DIR}/tests/mocks:${qtQmlPaths}'
   '';
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -170,9 +188,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   cmakeFlags = [
-    (lib.cmakeBool "ENABLE_LIBDEVICEINFO" true)
-    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
-    (lib.cmakeFeature "LOMIRI_KEYBOARD_PLUGIN_PATH" "${lib.getLib maliit-keyboard}/lib/maliit/keyboard2/languages")
+    (lib.strings.cmakeBool "ENABLE_LIBDEVICEINFO" true)
+    (lib.strings.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.strings.cmakeFeature "LOMIRI_KEYBOARD_PLUGIN_PATH" "${lib.getLib maliit-keyboard}/lib/maliit/keyboard2/languages")
   ];
 
   # The linking for this normally ignores missing symbols, which is inconvenient for figuring out why subpages may be
@@ -184,18 +202,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Parallelism breaks D-Bus tests
   enableParallelChecking = false;
 
+  # Not all tests use the wrapper that sets QML2_IMPORT_PATH, so need to export it here still
   preCheck = ''
     export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
-    export QML2_IMPORT_PATH=${
-      lib.makeSearchPathOutput "bin" qtbase.qtQmlPrefix (
-        [
-          qtdeclarative
-          lomiri-ui-toolkit
-          lomiri-settings-components
-        ]
-        ++ lomiri-ui-toolkit.propagatedBuildInputs
-      )
-    }
+    export QML2_IMPORT_PATH=${qtQmlPaths}
   '';
 
   postInstall = ''
diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
index 1d7358d967ea..d6644970aedb 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
@@ -18,6 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -65,6 +66,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.tests = {
     inherit (lomiri-system-settings-unwrapped.passthru.tests) pkg-config;
     standalone = nixosTests.lomiri-system-settings;
+    integration = nixosTests.lomiri.desktop-appinteractions;
   };
 
   meta = lomiri-system-settings-unwrapped.meta // {
