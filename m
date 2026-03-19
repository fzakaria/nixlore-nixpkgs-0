From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_095/100]_gnome-color-manager:_3.32.0_=E2=86=92_3.36.2?=
Date: Thu, 19 Mar 2026 11:27:19 +0000
Message-ID: <501286.patch.09982074e359@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/09982074e3593d682015e73c708d6ec31ee8eee5
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-color-manager/-/compare/3.32.0...3.36.2
---
 .../0001-Fix-build-with-Exiv2-0.28.patch      | 73 -------------------
 .../gn/gnome-color-manager/package.nix        | 18 +----
 2 files changed, 2 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch

diff --git a/pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch b/pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
deleted file mode 100644
index 96688c8d8086..000000000000
--- a/pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-From 0417f60c7e760e1ebc6acd3dc23818b38c3929e7 Mon Sep 17 00:00:00 2001
-From: Weijia Wang <contact@weijia.wang>
-Date: Mon, 7 Aug 2023 21:51:30 +0200
-Subject: [PATCH] Fix build with Exiv2 0.28
-
----
- src/gcm-helper-exiv.cpp | 20 ++++++++++++++++++--
- 1 file changed, 18 insertions(+), 2 deletions(-)
-
-diff --git a/src/gcm-helper-exiv.cpp b/src/gcm-helper-exiv.cpp
-index 7ec69948..23c8b320 100644
---- a/src/gcm-helper-exiv.cpp
-+++ b/src/gcm-helper-exiv.cpp
-@@ -22,6 +22,10 @@
- #include <exiv2/image.hpp>
- #include <exiv2/exif.hpp>
- 
-+#if EXIV2_MAJOR_VERSION >= 1 || (EXIV2_MAJOR_VERSION == 0 && EXIV2_MINOR_VERSION >= 28)
-+#define HAVE_EXIV2_0_28
-+#endif
-+
- #if EXIV2_MAJOR_VERSION >= 1 || (EXIV2_MAJOR_VERSION == 0 && EXIV2_MINOR_VERSION >= 27)
- #define HAVE_EXIV2_ERROR_CODE
- #include <exiv2/error.hpp>
-@@ -33,7 +37,11 @@
- int
- main (int argc, char* const argv[])
- {
-+#ifdef HAVE_EXIV2_0_28
-+	Exiv2::Image::UniquePtr image;
-+#else
- 	Exiv2::Image::AutoPtr image;
-+#endif
- 	Exiv2::ExifData exifData;
- 	std::string filename;
- 	std::string make;
-@@ -57,7 +65,9 @@ main (int argc, char* const argv[])
- 		if (argc == 2)
- 			filename = argv[1];
- 		if (filename.empty())
--#ifdef HAVE_EXIV2_ERROR_CODE
-+#ifdef HAVE_EXIV2_0_28
-+			throw Exiv2::Error(Exiv2::ErrorCode::kerErrorMessage, "No filename specified");
-+#elif defined(HAVE_EXIV2_ERROR_CODE)
- 			throw Exiv2::Error(Exiv2::kerErrorMessage, "No filename specified");
- #else
- 			throw Exiv2::Error(1, "No filename specified");
-@@ -70,7 +80,9 @@ main (int argc, char* const argv[])
- 		if (exifData.empty()) {
- 			std::string error(argv[1]);
- 			error += ": No Exif data found in the file";
--#ifdef HAVE_EXIV2_ERROR_CODE
-+#ifdef HAVE_EXIV2_0_28
-+			throw Exiv2::Error(Exiv2::ErrorCode::kerErrorMessage, error);
-+#elif defined(HAVE_EXIV2_ERROR_CODE)
- 			throw Exiv2::Error(Exiv2::kerErrorMessage, error);
- #else
- 			throw Exiv2::Error(1, error);
-@@ -89,7 +101,11 @@ main (int argc, char* const argv[])
- 		std::cout << model << "\n";
- 		std::cout << make << "\n";
- 		std::cout << serial << "\n";
-+#ifdef HAVE_EXIV2_0_28
-+	} catch (Exiv2::Error& e) {
-+#else
- 	} catch (Exiv2::AnyError& e) {
-+#endif
- 		std::cout << "Failed to load: " << e << "\n";
- 		retval = -1;
- 	}
--- 
-2.39.2 (Apple Git-143)
-
diff --git a/pkgs/by-name/gn/gnome-color-manager/package.nix b/pkgs/by-name/gn/gnome-color-manager/package.nix
index 8c9dbfda42d9..dba4765edd71 100644
--- a/pkgs/by-name/gn/gnome-color-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-color-manager/package.nix
@@ -11,27 +11,19 @@
   gnome,
   glib,
   gtk3,
-  libexif,
-  libtiff,
   colord,
-  colord-gtk,
-  libcanberra-gtk3,
   lcms2,
-  vte,
-  exiv2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-color-manager";
-  version = "3.32.0";
+  version = "3.36.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-color-manager/${lib.versions.majorMinor finalAttrs.version}/gnome-color-manager-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fDwXj6rPy/EdVt4izSZZRqfViqEOPNlowpOOL79Q/e4=";
+    hash = "sha256-OQTUKrtOpWbfC4gOgr8Ln4Y4bGkvFbMYRppMe+M6iH8=";
   };
 
-  patches = [ ./0001-Fix-build-with-Exiv2-0.28.patch ];
-
   nativeBuildInputs = [
     meson
     ninja
@@ -45,14 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk3
-    libexif
-    libtiff
     colord
-    colord-gtk
-    libcanberra-gtk3
     lcms2
-    vte
-    exiv2
   ];
 
   strictDeps = true;
