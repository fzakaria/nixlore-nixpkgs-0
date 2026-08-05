From: "oliverpool" <3864879+oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: 1.2.21 -> 1.2.26
Date: Wed, 05 Aug 2026 13:28:09 +0000
Message-ID: <549533.patch.9f54c17a5c02@nixpkgs.nixlore.dev>
In-Reply-To: <549533@nixpkgs.nixlore.dev>
References: <549533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549533/commits/9f54c17a5c02185d08ae435037c156f59de5db94
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strawberry/package.nix               | 10 ++--------
 .../strawberry/strawberry-tests-link-gst-app.patch   | 12 ------------
 2 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch

diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index e0fec5feda62..106743220b0d 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -37,21 +37,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "strawberry";
-  version = "1.2.21";
+  version = "1.2.26";
 
   src = fetchFromGitHub {
     owner = "strawberrymusicplayer";
     repo = "strawberry";
     rev = finalAttrs.finalPackage.version;
-    hash = "sha256-FI+lyVx9x82o2HZ9YysIlPsSAl94YUD8nrHP0HsmO2E=";
+    hash = "sha256-yBpKKKsFWN5MZvNm9q1Qp4p7vGyZFJ5Zhzgj0lqpeZA=";
   };
 
-  patches = [
-    # Link tests against missing gstreamer app
-    # https://github.com/strawberrymusicplayer/strawberry/pull/2252
-    ./strawberry-tests-link-gst-app.patch
-  ];
-
   # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
   postPatch = ''
     substituteInPlace src/context/contextalbum.cpp \
diff --git a/pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch b/pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch
deleted file mode 100644
index 59ec2860f493..000000000000
--- a/pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
-index 09cc4660..109396a7 100644
---- a/tests/CMakeLists.txt
-+++ b/tests/CMakeLists.txt
-@@ -77,6 +77,7 @@ macro(add_test_file test_source gui_required)
-       PkgConfig::GLIB
-       PkgConfig::GOBJECT
-       PkgConfig::GSTREAMER_BASE
-+      PkgConfig::GSTREAMER_APP
-       Qt${QT_VERSION_MAJOR}::Core
-       Qt${QT_VERSION_MAJOR}::Concurrent
-       Qt${QT_VERSION_MAJOR}::Network
