From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: 1.2.21 -> 1.2.31
Date: Fri, 04 Sep 2026 22:10:45 +0000
Message-ID: <560021.patch.df59774fabab@nixpkgs.nixlore.dev>
In-Reply-To: <560021@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021/commits/df59774fababef52fd18bb4a1b06ad8c9c65e5be
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:Claude Opus 4.8
---
 pkgs/by-name/st/strawberry/package.nix        | 40 ++++++++++++++-----
 .../strawberry-tests-link-gst-app.patch       | 12 ------
 2 files changed, 31 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/st/strawberry/strawberry-tests-link-gst-app.patch

diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index e0fec5feda62..4767a6a74d23 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -1,9 +1,12 @@
 {
+  _experimental-update-script-combinators,
   alsa-lib,
   boost,
   chromaprint,
   cmake,
+  common-updater-scripts,
   fetchFromGitHub,
+  fetchurl,
   fftw,
   glib-networking,
   gnutls,
@@ -17,9 +20,11 @@
   libmtp,
   libpthread-stubs,
   libpulseaudio,
+  libsecret,
   libselinux,
   libsepol,
   libtasn1,
+  libuchardet,
   ninja,
   nix-update-script,
   p11-kit,
@@ -37,23 +42,28 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "strawberry";
-  version = "1.2.21";
+  version = "1.2.31";
 
   src = fetchFromGitHub {
     owner = "strawberrymusicplayer";
     repo = "strawberry";
     rev = finalAttrs.finalPackage.version;
-    hash = "sha256-FI+lyVx9x82o2HZ9YysIlPsSAl94YUD8nrHP0HsmO2E=";
+    hash = "sha256-U9qRaadhhHmzWBPS4QhofKAyVkZ+o7+emfNuRZRKWA0=";
   };
 
-  patches = [
-    # Link tests against missing gstreamer app
-    # https://github.com/strawberrymusicplayer/strawberry/pull/2252
-    ./strawberry-tests-link-gst-app.patch
-  ];
+  # This is for the apicredentials.h file, when updating the package check that
+  # apicredentials.h contains only secrets and not injected code as it is not
+  # checked in to the GitHub Repository.
+  releaseTarball = fetchurl {
+    url = "https://github.com/strawberrymusicplayer/strawberry/releases/download/${finalAttrs.version}/strawberry-${finalAttrs.version}.tar.xz";
+    hash = "sha256-z/wM1FPzEmqTC55n9UflTZ/eDIdU/erYGF0rL1xowDc=";
+  };
 
-  # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
   postPatch = ''
+    tar -xOf "${finalAttrs.releaseTarball}" "strawberry-${finalAttrs.version}/src/apicredentials.h" > src/apicredentials.h
+
+    # the big strawberry shown in the context menu is *very* much in your face,
+    # so use the grey version instead
     substituteInPlace src/context/contextalbum.cpp \
       --replace-fail pictures/strawberry.png pictures/strawberry-grey.png
   '';
@@ -71,7 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     libidn2
     libmtp
     libpthread-stubs
+    libsecret
     libtasn1
+    libuchardet
     qt6.qtbase
     sqlite
     taglib
@@ -128,7 +140,17 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    {
+      command = [
+        (lib.getExe' common-updater-scripts "update-source-version")
+        "strawberry"
+        "--ignore-same-version"
+        "--source-key=releaseTarball"
+      ];
+    }
+  ];
 
   meta = {
     description = "Music player and music collection organizer";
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
