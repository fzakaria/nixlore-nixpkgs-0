From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-file-transfer: 4.5-unstable-2026-04-17 -> 4.6
Date: Tue, 13 Oct 2026 01:27:44 +0000
Message-ID: <573440.patch.1d82eb7646b3@nixpkgs.nixlore.dev>
In-Reply-To: <573440@nixpkgs.nixlore.dev>
References: <573440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573440/commits/1d82eb7646b31fdadcbc363ecd04da24163bc614
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch back to released version with the Darwin build fix now upstream.
---
 .../darwin-dont-vendor-dependencies.patch     | 21 -------------------
 .../an/android-file-transfer/package.nix      | 12 +++--------
 2 files changed, 3 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch

diff --git a/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch b/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
deleted file mode 100644
index 4d1afac81a50..000000000000
--- a/pkgs/by-name/an/android-file-transfer/darwin-dont-vendor-dependencies.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 574b354..1a62874 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -254,16 +254,6 @@ endif()
- 
- if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
- 	set(MACOSX_BUNDLE_LIBS)
--	if (OPENSSL_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/openssl@1.1/lib/libcrypto.1.1.dylib)
--	endif()
--	if (TAGLIB_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/taglib/lib/libtag.2.dylib)
--	endif()
--	if (FUSE_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/lib/libosxfuse.2.dylib)
--	endif()
--
- 	set(MACOSX_BUNDLE_LIBS_INSTALL)
- 	set(MACOSX_BUNDLE_ROOT_DIR "${CMAKE_INSTALL_PREFIX}/${CMAKE_PROJECT_NAME}.app")
- 	message(STATUS "bundle root dir: ${MACOSX_BUNDLE_ROOT_DIR}")
diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
index 850e6de13536..08fd8f9d9794 100644
--- a/pkgs/by-name/an/android-file-transfer/package.nix
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -11,21 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "android-file-transfer";
-  version = "4.5-unstable-2026-04-17";
+  version = "4.6";
 
   src = fetchFromGitHub {
     owner = "whoozle";
     repo = "android-file-transfer-linux";
-    # tag = "v${finalAttrs.version}";
-    # Switch to unreleased version for recent fixes, especially to fix the build on Darwin
-    # https://github.com/whoozle/android-file-transfer-linux/pull/360
-    # TODO: Switch back when the next version releases
-    rev = "88926930db41238c7b4d7237fc5849b9586cc7b8";
-    sha256 = "sha256-rk1QXq8JiLRZu+dz9HvWkOj5JyaLMXzTybByl46obE8=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-Ogq8aTOZvZTfceJuQ1vSjl5Lm5Ww/8jTUZwcXkDDaxI=";
   };
 
-  patches = [ ./darwin-dont-vendor-dependencies.patch ];
-
   nativeBuildInputs = [
     cmake
     readline
