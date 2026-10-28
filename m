From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-file-transfer: fix build on darwin
Date: Wed, 28 Oct 2026 08:15:12 +0000
Message-ID: <579963.patch.2746eb146f56@nixpkgs.nixlore.dev>
In-Reply-To: <579963@nixpkgs.nixlore.dev>
References: <579963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579963/commits/2746eb146f5666c89551ca7117205a16f1a723fc
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 4.6 on Darwin still needs darwin-dont-vendor-dependencies.patch
---
 .../darwin-dont-vendor-dependencies.patch     | 21 +++++++++++++++++++
 .../an/android-file-transfer/package.nix      |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch

diff --git a/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch b/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
new file mode 100644
index 000000000000..4d1afac81a50
--- /dev/null
+++ b/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
@@ -0,0 +1,21 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 574b354..1a62874 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -254,16 +254,6 @@ endif()
+ 
+ if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
+ 	set(MACOSX_BUNDLE_LIBS)
+-	if (OPENSSL_FOUND)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/openssl@1.1/lib/libcrypto.1.1.dylib)
+-	endif()
+-	if (TAGLIB_FOUND)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/taglib/lib/libtag.2.dylib)
+-	endif()
+-	if (FUSE_FOUND)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/lib/libosxfuse.2.dylib)
+-	endif()
+-
+ 	set(MACOSX_BUNDLE_LIBS_INSTALL)
+ 	set(MACOSX_BUNDLE_ROOT_DIR "${CMAKE_INSTALL_PREFIX}/${CMAKE_PROJECT_NAME}.app")
+ 	message(STATUS "bundle root dir: ${MACOSX_BUNDLE_ROOT_DIR}")
diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
index b135d5949546..231dce2fa51f 100644
--- a/pkgs/by-name/an/android-file-transfer/package.nix
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-Ogq8aTOZvZTfceJuQ1vSjl5Lm5Ww/8jTUZwcXkDDaxI=";
   };
 
+  patches = [ ./darwin-dont-vendor-dependencies.patch ];
+
   nativeBuildInputs = [
     cmake
     readline
