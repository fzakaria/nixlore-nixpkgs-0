From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jellyfin-media-player: fix darwin build
Date: Wed, 26 Nov 2025 19:34:57 +0000
Message-ID: <465340.patch.f933ee8d7f52@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340/commits/f933ee8d7f522df75f16ce8203f2e6c614c41520
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin-use-store-frameworks.patch         | 30 +++++++++++++++++++
 .../video/jellyfin-media-player/default.nix   | 10 +++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/video/jellyfin-media-player/darwin-use-store-frameworks.patch

diff --git a/pkgs/applications/video/jellyfin-media-player/darwin-use-store-frameworks.patch b/pkgs/applications/video/jellyfin-media-player/darwin-use-store-frameworks.patch
new file mode 100644
index 000000000000..3f1c7bfd102d
--- /dev/null
+++ b/pkgs/applications/video/jellyfin-media-player/darwin-use-store-frameworks.patch
@@ -0,0 +1,30 @@
+diff -ur a/CMakeModules/CompleteBundleOSX.cmake.in b/CMakeModules/CompleteBundleOSX.cmake.in
+--- a/CMakeModules/CompleteBundleOSX.cmake.in	1969-12-31 19:00:01.000000000 -0500
++++ b/CMakeModules/CompleteBundleOSX.cmake.in	2025-11-26 22:17:36.915879421 -0500
+@@ -1,5 +1,5 @@
+ set(app "${CMAKE_INSTALL_PREFIX}/@EXE@")
+-set(weprocess "${app}/Contents/Frameworks/QtWebEngineCore.framework/Versions/Current/Helpers/QtWebEngineProcess.app")
++set(weprocess "@qtwebengine@/lib/QtWebEngineCore.framework/Versions/Current/Helpers/QtWebEngineProcess.app")
+ 
+ set(args ${app})
+ list(APPEND args "-verbose=2")
+@@ -11,12 +11,6 @@
+ set(ENV{DYLD_LIBRARY_PATH} @QTROOT@/lib:@DEPENDENCY_ROOT@/lib)
+ set(ENV{DYLD_FRAMEWORK_PATH} @QTROOT@/lib:@DEPENDENCY_ROOT@/lib)
+ 
+-execute_process(
+-  COMMAND ${CMAKE_COMMAND} -E remove "${app}/Contents/Resources/qt.conf"
+-  COMMAND "@QTROOT@/bin/macdeployqt" ${args}
+-  WORKING_DIRECTORY "@QTROOT@/bin"
+-)
+-
+ #set(ENTITLEMENTS --entitlements @SOURCE_ROOT@/bundle/osx/Konvergo.entitlements)
+ #set(CODESIGN codesign ${ENTITLEMENTS} --force --sign "Developer ID Application: Plex Inc.")
+ 
+@@ -63,4 +57,4 @@
+   if(NOT ${result} EQUAL 0)
+     message(FATAL_ERROR "Failed to verify binary!")
+   endif(NOT ${result} EQUAL 0)
+-endif(@DO_SIGN@)
+\ No newline at end of file
++endif(@DO_SIGN@)
diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
index cdc07ddf0b09..589613c07112 100644
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ b/pkgs/applications/video/jellyfin-media-player/default.nix
@@ -23,6 +23,7 @@
   qtwayland,
   qtwebchannel,
   qtwebengine,
+  substitute,
   stdenv,
   withDbus ? stdenv.hostPlatform.isLinux,
   wrapQtAppsHook,
@@ -44,6 +45,15 @@ stdenv.mkDerivation rec {
     #./fix-web-path.patch
     # disable update notifications since the end user can't simply download the release artifacts to update
     ./disable-update-notifications.patch
+    # Don’t copy the dylibs and frameworks into the app bundle
+    (substitute {
+      src = ./darwin-use-store-frameworks.patch;
+      substitutions = [
+        "--subst-var-by"
+        "qtwebengine"
+        (lib.getLib qtwebengine)
+      ];
+    })
   ];
 
   buildInputs = [
