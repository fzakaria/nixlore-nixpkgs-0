From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panotools: add cmake4 patch from upstream
Date: Tue, 23 Sep 2025 15:20:51 +0000
Message-ID: <445563.patch.5b30a9ecfdf0@nixpkgs.nixlore.dev>
In-Reply-To: <445563@nixpkgs.nixlore.dev>
References: <445563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445563/commits/5b30a9ecfdf0ab0d0dd68800a3acf5d72d4c8193
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From:
- https://sourceforge.net/p/panotools/libpano13/ci/698e20b4d296c1dbde9d010c3fb8d54050e56ddb/
- https://sourceforge.net/p/panotools/libpano13/ci/6b0f2a5ef7a0490866fb224158d1dfbb8bf5896f/
---
 pkgs/by-name/pa/panotools/cmake4.patch | 32 ++++++++++++++++++++++++++
 pkgs/by-name/pa/panotools/package.nix  |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pa/panotools/cmake4.patch

diff --git a/pkgs/by-name/pa/panotools/cmake4.patch b/pkgs/by-name/pa/panotools/cmake4.patch
new file mode 100644
index 000000000000..13d12cc103f8
--- /dev/null
+++ b/pkgs/by-name/pa/panotools/cmake4.patch
@@ -0,0 +1,32 @@
+Subject: Vendor upstream patches (mercurial/sourceforge)
+Author: Andreas Metzler
+
+From:
+- https://sourceforge.net/p/panotools/libpano13/ci/698e20b4d296c1dbde9d010c3fb8d54050e56ddb/
+- https://sourceforge.net/p/panotools/libpano13/ci/6b0f2a5ef7a0490866fb224158d1dfbb8bf5896f/
+
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -28,8 +28,7 @@
+ ## may need to edit the wxWidgets version number below.
+ ##
+ 
+-# require at least cmake 3.0
+-cmake_minimum_required(VERSION 3.0)
++cmake_minimum_required(VERSION 3.12...4.0)
+ if(POLICY CMP0074)
+   cmake_policy(SET CMP0074 NEW)
+ endif()
+@@ -382,12 +382,12 @@
+ endif()
+ 
+ # create TAGS file
+-ADD_CUSTOM_COMMAND( OUTPUT ctags POST_BUILD
+-                   COMMAND ctags-exuberant -e *.c *.h tools/*.c
++ADD_CUSTOM_COMMAND( OUTPUT ${PROJECT_SOURCE_DIR}/TAGS
++                   COMMAND ctags -e *.c *.h tools/*.c
+                    WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/
+                    COMMENT "Build TAGS file"
+                  )
+-ADD_CUSTOM_TARGET( TAGS DEPENDS ctags)
++ADD_CUSTOM_TARGET( TAGS DEPENDS ${PROJECT_SOURCE_DIR}/TAGS)
diff --git a/pkgs/by-name/pa/panotools/package.nix b/pkgs/by-name/pa/panotools/package.nix
index f9af218e70ed..fe5e41c95c12 100644
--- a/pkgs/by-name/pa/panotools/package.nix
+++ b/pkgs/by-name/pa/panotools/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-r/xoMM2+ccKNJzHcv43qKs2m2f/UYJxtvzugxoRAqOM=";
   };
 
+  patches = [ ./cmake4.patch ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
