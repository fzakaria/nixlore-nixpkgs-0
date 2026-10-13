From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/54] swiftPackages.indexstore-db: init at 6.4.0
Date: Tue, 13 Oct 2026 03:50:38 +0000
Message-ID: <573476.patch.bff61b684be6@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/bff61b684be6a1a62706bf43e3f324913f7cdcde
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/IndexStoreDBConfig.cmake            |   7 ++
 .../by-name/in/indexstore-db/package.nix      | 101 ++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       |  28 +++++
 pkgs/development/compilers/swift/sources.json |   3 +
 4 files changed, 139 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/in/indexstore-db/files/IndexStoreDBConfig.cmake
 create mode 100644 pkgs/development/compilers/swift/by-name/in/indexstore-db/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/in/indexstore-db/patches/0001-gnu-install-dirs.patch

diff --git a/pkgs/development/compilers/swift/by-name/in/indexstore-db/files/IndexStoreDBConfig.cmake b/pkgs/development/compilers/swift/by-name/in/indexstore-db/files/IndexStoreDBConfig.cmake
new file mode 100644
index 000000000000..c755f6384fb5
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/in/indexstore-db/files/IndexStoreDBConfig.cmake
@@ -0,0 +1,7 @@
+if (NOT TARGET IndexStoreDB)
+    add_library(IndexStoreDB @buildType@ IMPORTED)
+    set_target_properties(IndexStoreDB PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}IndexStoreDB${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
+    )
+endif ()
diff --git a/pkgs/development/compilers/swift/by-name/in/indexstore-db/package.nix b/pkgs/development/compilers/swift/by-name/in/indexstore-db/package.nix
new file mode 100644
index 000000000000..b9b6480c89f0
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/in/indexstore-db/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
+  ninja,
+  stdenv,
+  swift,
+  swift-collections,
+  swift-corelibs-foundation,
+  swift-corelibs-libdispatch,
+  swift-foundation,
+  swift-foundation-icu,
+  swift-lmdb,
+  swift_sources,
+  swift_release,
+}:
+
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+
+  swift' = swift.override {
+    enableRepl = false;
+    enableSourceKitLSP = false;
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "indexstore-db";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "indexstore-db";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.indexstore-db) hash;
+  };
+
+  patches = [ ./patches/0001-gnu-install-dirs.patch ];
+
+  strictDeps = true;
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift'
+    fixUnhelpfulCmakeRpathsHook
+  ];
+
+  buildInputs = [
+    swift-collections
+    swift-lmdb
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    swift-corelibs-foundation
+    swift-corelibs-libdispatch
+    swift-foundation
+  ];
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mv "$out/lib/swift/darwin" "$out/lib/swift/${swiftPlatform}"
+    ''
+    + ''
+      moveToOutput lib/swift/${swiftPlatform} "$dev"
+
+      # Install CMake config file for the IndexStoreDB library.
+      mkdir -p "''${!outputDev}/lib/cmake/IndexStoreDB"
+      substitute ${./files/IndexStoreDBConfig.cmake} "''${!outputDev}/lib/cmake/IndexStoreDB/IndexStoreDBConfig.cmake" \
+        --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+        --replace-fail '@dev@' "''${!outputDev}" \
+        --replace-fail '@lib@' "''${!outputLib}" \
+        --replace-fail '@swiftPlatform@' ${swiftPlatform}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isElf ''
+      patchelf "''${!outputLib}/lib/libIndexStoreDB.so" \
+        --add-rpath ${lib.escapeShellArg (lib.makeLibraryPath [ swift-lmdb ])}
+    '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/swiftlang/swift-tools-protocols";
+    description = "Support types used by the Swift toolchain";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift/by-name/in/indexstore-db/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift/by-name/in/indexstore-db/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..1ab9898f458c
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/in/indexstore-db/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 9 Oct 2026 14:37:23 -0400
+Subject: [PATCH] gnu-install-dirs
+
+---
+ Sources/IndexStoreDB/CMakeLists.txt | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/Sources/IndexStoreDB/CMakeLists.txt b/Sources/IndexStoreDB/CMakeLists.txt
+index cdc008c..86e65a8 100644
+--- a/Sources/IndexStoreDB/CMakeLists.txt
++++ b/Sources/IndexStoreDB/CMakeLists.txt
+@@ -25,8 +25,8 @@ if(NOT CMAKE_SYSTEM_NAME STREQUAL Darwin)
+ endif()
+ 
+ install(TARGETS IndexStoreDB
+-  ARCHIVE DESTINATION lib/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/$<LOWER_CASE:${CMAKE_SYSTEM_NAME}>
+-  LIBRARY DESTINATION lib/swift$<$<NOT:$<BOOL:${BUILD_SHARED_LIBS}>>:_static>/$<LOWER_CASE:${CMAKE_SYSTEM_NAME}>
+-  RUNTIME DESTINATION bin)
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+ install_swiftmodule(IndexStoreDB)
+ set_property(GLOBAL APPEND PROPERTY IndexStoreDB_EXPORTS IndexStoreDB)
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index 77a81fd300aa..d1e4fd8847e8 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -1,4 +1,7 @@
 {
+  "indexstore-db": {
+    "hash": "sha256-okJrYhn2LmRNV+Wn/QM1W6yxbt/s1X7L2kmUccxD74o="
+  },
   "llvm-project": {
     "hash": "sha256-EzSgVCdEYtrrC9fjqUVu4ALp8FmtwgLfLzL/pMQKb/4="
   },
