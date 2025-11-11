From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-color-monitor: 0.9.3 -> 0.9.5
Date: Tue, 11 Nov 2025 09:09:37 +0000
Message-ID: <460615.patch.5febdb24780f@nixpkgs.nixlore.dev>
In-Reply-To: <460615@nixpkgs.nixlore.dev>
References: <460615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460615/commits/5febdb24780ffe7ba3a46f1d670a1053bc8f1366
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-color-monitor.diff | 13 +++++++++++++
 .../video/obs-studio/plugins/obs-color-monitor.nix  | 12 +++++++++---
 2 files changed, 22 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-color-monitor.diff

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.diff b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.diff
new file mode 100644
index 000000000000..2b75bead31a7
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.diff
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 10c4046..4c27389 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -29,7 +29,7 @@ if(${CMAKE_SOURCE_DIR} STREQUAL ${CMAKE_CURRENT_SOURCE_DIR})
+ 	find_package(obs-frontend-api REQUIRED)
+ 	include(cmake/ObsPluginHelpers.cmake)
+ 	add_library(OBS::frontend-api ALIAS OBS::obs-frontend-api)
+-	find_qt(VERSION ${QT_VERSION} COMPONENTS Widgets Core COMPONENTS_LINUX Gui)
++	find_qt(VERSION ${QT_VERSION} COMPONENTS Widgets Core COMPONENTS_LINUX GuiPrivate)
+ endif()
+ 
+ configure_file(
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
index 8aac08543123..5a700ae651ec 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
@@ -9,15 +9,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-color-monitor";
-  version = "0.9.3";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "norihiro";
     repo = "obs-color-monitor";
     tag = finalAttrs.version;
-    hash = "sha256-TwsEIOgQjj1wza7i8nne63oBM3FB6GmMjCq8/PuiWHs=";
+    hash = "sha256-1QB9iV5We1LQ/pj7KEHThUL6RTlO/qXPM5Op8O0RzUQ=";
   };
 
+  # Remove after https://github.com/norihiro/obs-color/monitor/pull/124 is released
+  patches = [ ./obs-color-monitor.diff ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
@@ -38,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/norihiro/obs-color-monitor";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ hlad ];
+    maintainers = with lib.maintainers; [
+      hlad
+      jonhermansen
+    ];
   };
 })
