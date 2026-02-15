From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-media-controls: fix build
Date: Sun, 15 Feb 2026 13:34:33 +0000
Message-ID: <490666.patch.2aff7804840b@nixpkgs.nixlore.dev>
In-Reply-To: <490666@nixpkgs.nixlore.dev>
References: <490666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490666/commits/2aff7804840bc5d14c79d9d01532f1b257877dfa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +-
 .../obs-studio/plugins/obs-media-controls.nix | 40 ----------------
 .../plugins/obs-media-controls/default.nix    | 46 +++++++++++++++++++
 .../obs-media-controls/fix-cmake.patch        | 25 ++++++++++
 4 files changed, 72 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-media-controls.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-media-controls/fix-cmake.patch

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 91a0459854bf..1d6eb5b49f79 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -52,7 +52,7 @@
 
   obs-markdown = callPackage ./obs-markdown.nix { };
 
-  obs-media-controls = qt6Packages.callPackage ./obs-media-controls.nix { };
+  obs-media-controls = qt6Packages.callPackage ./obs-media-controls { };
 
   obs-move-transition = callPackage ./obs-move-transition.nix { };
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls.nix
deleted file mode 100644
index c4d970a15d92..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-media-controls.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qtbase,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-media-controls";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-media-controls";
-    tag = finalAttrs.version;
-    hash = "sha256-CElK9e+wpnMiup6DwdQpQfVMm6atXvz+JYHsGnv3lFo=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to add a Media Controls dock";
-    homepage = "https://github.com/exeldro/obs-media-controls";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix
new file mode 100644
index 000000000000..61a1936ae9b0
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-media-controls";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-media-controls";
+    tag = finalAttrs.version;
+    hash = "sha256-CElK9e+wpnMiup6DwdQpQfVMm6atXvz+JYHsGnv3lFo=";
+  };
+
+  patches = [
+    # Fix cmake build with qt 6.10
+    # Submitted upstream: https://github.com/exeldro/obs-media-controls/pull/28
+    ./fix-cmake.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    rm -rf $out/obs-plugins $out/data
+  '';
+
+  meta = {
+    description = "Plugin for OBS Studio to add a Media Controls dock";
+    homepage = "https://github.com/exeldro/obs-media-controls";
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/fix-cmake.patch b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/fix-cmake.patch
new file mode 100644
index 000000000000..19f06388ca20
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/fix-cmake.patch
@@ -0,0 +1,25 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 95172a0..3be0ec3 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -25,7 +25,7 @@ else()
+   target_link_libraries(${PROJECT_NAME} PRIVATE OBS::frontend-api)
+ endif()
+ 
+-find_package(Qt6 COMPONENTS Widgets Core)
++find_package(Qt6 REQUIRED COMPONENTS Widgets Core)
+ if(BUILD_OUT_OF_TREE)
+   if(OS_LINUX OR OS_FREEBSD OR OS_OPENBSD)
+     find_package(Qt6 REQUIRED Gui)
+@@ -33,8 +33,9 @@ if(BUILD_OUT_OF_TREE)
+ endif()
+ target_link_libraries(${PROJECT_NAME} PRIVATE Qt::Core Qt::Widgets)
+ 
+-if((OS_LINUX OR OS_FREEBSD OR OS_OPENBSD) AND Qt_VERSION VERSION_LESS "6.9.0")
+-	target_link_libraries(${PROJECT_NAME} PRIVATE Qt::GuiPrivate)
++if((OS_LINUX OR OS_FREEBSD OR OS_OPENBSD) AND Qt6_VERSION VERSION_LESS "6.9.0")
++  find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
++  target_link_libraries(${PROJECT_NAME} PRIVATE Qt::GuiPrivate)
+ endif()
+ 
+ target_compile_options(
