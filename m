From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brokkr-flash: init at 2.5.0
Date: Fri, 28 Aug 2026 17:06:59 +0000
Message-ID: <557450.patch.420cc32e3a54@nixpkgs.nixlore.dev>
In-Reply-To: <557450@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450/commits/420cc32e3a54a601300aecb2092fcc0684b0c689
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../br/brokkr-flash/fix-cmake-install.patch   | 18 ++++
 pkgs/by-name/br/brokkr-flash/package.nix      | 88 +++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/br/brokkr-flash/fix-cmake-install.patch
 create mode 100644 pkgs/by-name/br/brokkr-flash/package.nix

diff --git a/pkgs/by-name/br/brokkr-flash/fix-cmake-install.patch b/pkgs/by-name/br/brokkr-flash/fix-cmake-install.patch
new file mode 100644
index 000000000000..86e3ac9dd3ce
--- /dev/null
+++ b/pkgs/by-name/br/brokkr-flash/fix-cmake-install.patch
@@ -0,0 +1,18 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6c97d18..987e44d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -431,13 +431,6 @@ target_compile_definitions(brokkr PRIVATE
+ if(WIN32)
+     set(BROKKR_DEPLOY_TOOL_OPTIONS DEPLOY_TOOL_OPTIONS --no-compiler-runtime)
+ endif()
+-qt_generate_deploy_app_script(
+-    TARGET brokkr
+-    OUTPUT_SCRIPT deploy_script
+-    NO_UNSUPPORTED_PLATFORM_ERROR
+-    ${BROKKR_DEPLOY_TOOL_OPTIONS}
+-)
+-install(SCRIPT ${deploy_script})
+ install(TARGETS brokkr
+     RUNTIME DESTINATION bin
+     BUNDLE  DESTINATION .
diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
new file mode 100644
index 000000000000..486ff9fad99c
--- /dev/null
+++ b/pkgs/by-name/br/brokkr-flash/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  cmake,
+  fmt_11,
+  qt6,
+  spdlog,
+  icoutils,
+  debug ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brokkr-flash";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Gabriel2392";
+    repo = "brokkr-flash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5IwMu3HPhWHG2I2yBooeFrtL4uL7y2HKh362wBhWyGc=";
+  };
+
+  patches = [
+    # Remove install script generation:
+    # This is needed to fix installPhase
+    # The scripts are not needed when using nix anyway
+    ./fix-cmake-install.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    icoutils
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  cmakeBuildType = if debug then "Debug" else "Release";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SPDLOG" "${spdlog.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_11.src}")
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    icotool -x $src/assets/brokkr.ico
+    mv brokkr_1_256x256x32.png $out/share/icons/hicolor/256x256/apps/brokkr.png
+    rm -rf $out/lib $out/include
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "brokkr";
+      desktopName = "Brokkr";
+      comment = "Samsung device flashing utility";
+      exec = "brokkr";
+      terminal = false;
+      icon = "brokkr";
+      categories = [ "Utility" ];
+      keywords = [
+        "samsung"
+        "odin"
+        "heimdall"
+        "flash"
+      ];
+    })
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Samsung device flashing utility";
+    homepage = "https://github.com/Gabriel2392/brokkr-flash";
+    changelog = "https://github.com/Gabriel2392/brokkr-flash/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "brokkr";
+  };
+})
