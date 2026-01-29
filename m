From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiledb: regenerate capnproto before building
Date: Thu, 29 Jan 2026 13:55:25 +0000
Message-ID: <485054.patch.0cdfc6283743@nixpkgs.nixlore.dev>
In-Reply-To: <485054@nixpkgs.nixlore.dev>
References: <485054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485054/commits/0cdfc62837431ec4ed78af8fadcef78fe4714a3f
X-GitHub-Login: willcl-ark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the need to keep the capnproto version in sync.
---
 ...fix-cross-compilation-with-capnproto.patch | 29 +++++++++++++++++++
 pkgs/by-name/ti/tiledb/package.nix            |  7 +++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ti/tiledb/0001-fix-cross-compilation-with-capnproto.patch

diff --git a/pkgs/by-name/ti/tiledb/0001-fix-cross-compilation-with-capnproto.patch b/pkgs/by-name/ti/tiledb/0001-fix-cross-compilation-with-capnproto.patch
new file mode 100644
index 000000000000..6dfe5bd21b59
--- /dev/null
+++ b/pkgs/by-name/ti/tiledb/0001-fix-cross-compilation-with-capnproto.patch
@@ -0,0 +1,29 @@
+From 300f6e39cfc1723f0c703a3050cf0c2fd943baee Mon Sep 17 00:00:00 2001
+From: Michael Daniels <mdaniels5757@gmail.com>
+Date: Sun, 15 Mar 2026 10:14:06 -0400
+Subject: [PATCH] fix cross-compilation with capnproto
+
+See https://github.com/capnproto/capnproto/issues/1802
+---
+ tiledb/CMakeLists.txt | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/tiledb/CMakeLists.txt b/tiledb/CMakeLists.txt
+index 8bf8559ed..1b5adb80c 100644
+--- a/tiledb/CMakeLists.txt
++++ b/tiledb/CMakeLists.txt
+@@ -617,6 +617,11 @@ target_include_directories(TILEDB_CORE_OBJECTS
+ # Serialization
+ if(TILEDB_SERIALIZATION)
+   find_package(CapnProto REQUIRED)
++  find_program(CAPNP_EXECUTABLE_HOST capnp REQUIRED)
++  set_target_properties(CapnProto::capnp_tool PROPERTIES
++    IMPORTED_LOCATION ${CAPNP_EXECUTABLE_HOST}
++  )
++
+   target_link_libraries(TILEDB_CORE_OBJECTS_ILIB
+           INTERFACE
+           CapnProto::capnp
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index e05636bcb210..5ce2f311116a 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wzeWLwwsZXtrKsmlglZG7YvIki/ba7IwsDBq+40ltcg=";
   };
 
+  patches = [ ./0001-fix-cross-compilation-with-capnproto.patch ];
+
   postPatch = ''
     substituteInPlace tiledb/sm/misc/test/unit_parse_argument.cc \
       --replace-fail '"catch.hpp"' '<catch2/catch_all.hpp>'
@@ -66,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!useAVX2) "-DCOMPILER_SUPPORTS_AVX2=FALSE";
 
   nativeBuildInputs = [
+    capnproto
     clang-tools
     cmake
     python3
@@ -92,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  preBuild = ''
+    cmake --build . --target update-serialization
+  '';
+
   nativeCheckInputs = [
     gtest
   ];
