From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: 1.2.18 -> 1.2.21
Date: Sun, 26 Apr 2026 03:28:14 +0000
Message-ID: <513573.patch.4ed9282b387e@nixpkgs.nixlore.dev>
In-Reply-To: <513573@nixpkgs.nixlore.dev>
References: <513573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513573/commits/4ed9282b387e7231b5d2e1dc6a032067877a25f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://raw.githubusercontent.com/jonaski/strawberry/1.2.21/Changelog

Co-authored-by: oliverpool <git@olivier.pfad.fr>
---
 pkgs/by-name/st/strawberry/package.nix         | 18 ++++++++++++++----
 .../strawberry-tests-link-gst-app.patch        | 12 ++++++++++++
 2 files changed, 26 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch

diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index d315a82498fd..0df5c8d8d9ba 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -30,7 +30,6 @@
   taglib,
   util-linux,
   sparsehash,
-  rapidjson,
 
   # tests
   gtest,
@@ -38,15 +37,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "strawberry";
-  version = "1.2.18";
+  version = "1.2.21";
 
   src = fetchFromGitHub {
     owner = "jonaski";
     repo = "strawberry";
     rev = finalAttrs.finalPackage.version;
-    hash = "sha256-5h1psYJDKnFFgIGZY3ecCttgkR+zuUwa3b/A4keLk9o=";
+    hash = "sha256-FI+lyVx9x82o2HZ9YysIlPsSAl94YUD8nrHP0HsmO2E=";
   };
 
+  patches = [
+    # Link tests against missing gstreamer app
+    # https://github.com/strawberrymusicplayer/strawberry/pull/2252
+    ./strawberry-tests-link-gst-app.patch
+  ];
+
   # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
   postPatch = ''
     substituteInPlace src/context/contextalbum.cpp \
@@ -71,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     taglib
     sparsehash
-    rapidjson
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio
@@ -108,6 +112,12 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     # defaults to "xcb" otherwise, which requires a display
     export QT_QPA_PLATFORM=offscreen
+
+    # The waveformloader test calls QStandardPaths::setTestModeEnabled(true) which
+    # expects a writable $HOME
+    # https://doc.qt.io/qt-6/qstandardpaths.html#setTestModeEnabled
+    # https://github.com/strawberrymusicplayer/strawberry/blob/dc831c03bd5863f133dd9f57eba75dafb27e5cf8/tests/src/waveformloader_test.cpp#L67
+    export HOME=$(mktemp -d)
   '';
   doCheck = true;
 
diff --git a/pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch b/pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch
new file mode 100644
index 000000000000..59ec2860f493
--- /dev/null
+++ b/pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 09cc4660..109396a7 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -77,6 +77,7 @@ macro(add_test_file test_source gui_required)
+       PkgConfig::GLIB
+       PkgConfig::GOBJECT
+       PkgConfig::GSTREAMER_BASE
++      PkgConfig::GSTREAMER_APP
+       Qt${QT_VERSION_MAJOR}::Core
+       Qt${QT_VERSION_MAJOR}::Concurrent
+       Qt${QT_VERSION_MAJOR}::Network
