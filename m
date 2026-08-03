From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xiphos: 4.3.2 -> 4.4.0
Date: Mon, 03 Aug 2026 03:08:01 +0000
Message-ID: <548658.patch.adb9f600e91c@nixpkgs.nixlore.dev>
In-Reply-To: <548658@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658/commits/adb9f600e91cbff28e6471e43f91480f7ce65fbf
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* New upstream release
* Adds support for speechd TTS services
* Drops hard dependency on GtkHTML (this should be the final package
  using it). Editor now uses native GTK TextView widget
---
 ...001-Add-dbus-glib-dependency-to-main.patch | 41 -------------------
 pkgs/by-name/xi/xiphos/package.nix            | 23 ++++-------
 2 files changed, 7 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/xi/xiphos/0001-Add-dbus-glib-dependency-to-main.patch

diff --git a/pkgs/by-name/xi/xiphos/0001-Add-dbus-glib-dependency-to-main.patch b/pkgs/by-name/xi/xiphos/0001-Add-dbus-glib-dependency-to-main.patch
deleted file mode 100644
index c603565f4310..000000000000
--- a/pkgs/by-name/xi/xiphos/0001-Add-dbus-glib-dependency-to-main.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 0e9e686c902935c0f00afdf9d0d45f9635995988 Mon Sep 17 00:00:00 2001
-From: Jan Tojnar <jtojnar@gmail.com>
-Date: Sat, 15 Jan 2022 05:00:37 +0100
-Subject: [PATCH] Add dbus-glib dependency to main
-
-It is required through the ipc header and the build will fail without it on Nix:
-
-	In file included from /build/source/src/main/search_sidebar.cc:48:
-	/build/source/src/gui/ipc.h:26:10: fatal error: dbus/dbus-glib.h: No such file or directory
-	   26 | #include <dbus/dbus-glib.h>
-	      |          ^~~~~~~~~~~~~~~~~~
-	compilation terminated.
----
- src/main/CMakeLists.txt | 11 +++++++++++
- 1 file changed, 11 insertions(+)
-
-diff --git a/src/main/CMakeLists.txt b/src/main/CMakeLists.txt
-index 49b86371..bb8e4bb6 100644
---- a/src/main/CMakeLists.txt
-+++ b/src/main/CMakeLists.txt
-@@ -77,6 +77,17 @@
-   PkgConfig::Biblesync
-   )
-
-+IF (DBUS)
-+  target_include_directories (main
-+    PRIVATE ${CMAKE_CURRENT_BINARY_DIR}
-+    PkgConfig::DBus
-+    )
-+  target_link_libraries(main
-+    PRIVATE
-+    PkgConfig::DBus
-+    )
-+ENDIF (DBUS)
-+
- if(WK_FOUND)
-   target_compile_definitions(main
-     PRIVATE
--- 
-2.34.1
-
diff --git a/pkgs/by-name/xi/xiphos/package.nix b/pkgs/by-name/xi/xiphos/package.nix
index 92ef69d02a1b..5a8ee1405b61 100644
--- a/pkgs/by-name/xi/xiphos/package.nix
+++ b/pkgs/by-name/xi/xiphos/package.nix
@@ -2,15 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  appstream-glib,
+  appstream,
   biblesync,
   cmake,
-  dbus-glib,
   desktop-file-utils,
   docbook2x,
   docbook_xml_dtd_412,
   glib,
-  gtkhtml,
   icu,
   intltool,
   itstool,
@@ -18,6 +16,7 @@
   libxslt,
   minizip,
   pkg-config,
+  speechd-minimal,
   sword,
   webkitgtk_4_1,
   wrapGAppsHook3,
@@ -27,23 +26,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xiphos";
-  version = "4.3.2";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "crosswire";
     repo = "xiphos";
     tag = finalAttrs.version;
-    hash = "sha256-HTndBWfze8tV4G9npLYB7SkgpJNQcQBZqHKjxhZU6JY=";
+    hash = "sha256-csbhlYSn/TFxZV/pGHgJT4Hnqa26BZQUKD/CBHhxi/U=";
   };
 
-  patches = [
-    # Fix D-Bus build
-    # https://github.com/crosswire/xiphos/pull/1103
-    ./0001-Add-dbus-glib-dependency-to-main.patch
-  ];
-
   nativeBuildInputs = [
-    appstream-glib # for appstream-util
+    appstream
     cmake
     desktop-file-utils # for desktop-file-validate
     docbook2x
@@ -59,19 +52,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     biblesync
-    dbus-glib
     glib
-    gtkhtml
     icu
     libuuid
     minizip
+    speechd-minimal
     sword
     webkitgtk_4_1
   ];
 
   cmakeFlags = [
-    # WebKit-based editor does not build.
-    "-DGTKHTML=ON"
+    "-DGTKTVEDITOR=ON"
   ];
 
   preConfigure = ''
