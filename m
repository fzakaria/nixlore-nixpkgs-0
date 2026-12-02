From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-vertical-canvas: modernise plugin
Date: Wed, 02 Dec 2026 11:11:18 +0000
Message-ID: <596557.patch.5a4204cddee3@nixpkgs.nixlore.dev>
In-Reply-To: <596557@nixpkgs.nixlore.dev>
References: <596557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596557/commits/5a4204cddee384e4456c027335b8ae79a15c0738
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-vertical-canvas.diff          | 13 -----
 .../plugins/obs-vertical-canvas.nix           | 52 -----------------
 .../plugins/obs-vertical-canvas/package.nix   | 58 +++++++++++++++++++
 3 files changed, 58 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.diff
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.diff b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.diff
deleted file mode 100644
index ddd2fc4c234c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 10ef443..5db6d37 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -28,7 +28,7 @@ endif()
- find_package(Qt6 COMPONENTS Widgets Core)
- if(BUILD_OUT_OF_TREE)
-   if(OS_LINUX OR OS_FREEBSD OR OS_OPENBSD)
--    find_package(Qt6 REQUIRED Gui)
-+    find_package(Qt6 REQUIRED GuiPrivate)
-   endif()
- endif()
- target_link_libraries(${PROJECT_NAME} PRIVATE Qt::Core Qt::Widgets)
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
deleted file mode 100644
index e082c31cad93..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  curl,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-vertical-canvas";
-  version = "1.6.8";
-
-  src = fetchFromGitHub {
-    owner = "Aitum";
-    repo = "obs-vertical-canvas";
-    rev = version;
-    hash = "sha256-GwKlckNMwuC9SZq3JzuPXtVEaOp5FMqT+IupyJt6w7w=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    curl
-    obs-studio
-    qt6.qtbase
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_OUT_OF_TREE=On"
-    ''-DCMAKE_CXX_FLAGS="-Wno-error=deprecated-declarations"''
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    rm -rf $out/data
-    rm -rf $out/obs-plugins
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to add vertical canvas";
-    homepage = "https://github.com/Aitum/obs-vertical-canvas";
-    maintainers = with lib.maintainers; [
-      flexiondotorg
-      jonhermansen
-    ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
new file mode 100644
index 000000000000..c98baca53447
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-vertical-canvas";
+  version = "1.6.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Aitum";
+    repo = "obs-vertical-canvas";
+    tag = finalAttrs.version;
+    hash = "sha256-GwKlckNMwuC9SZq3JzuPXtVEaOp5FMqT+IupyJt6w7w=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    curl
+    obs-studio
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    rm -rf $out/data
+    rm -rf $out/obs-plugins
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to add vertical canvas";
+    homepage = "https://github.com/Aitum/obs-vertical-canvas";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      jonhermansen
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
