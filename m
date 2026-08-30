From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] swiftPackages_ng.swift-collections: init at 1.6.0
Date: Sun, 30 Aug 2026 03:42:40 +0000
Message-ID: <557896.patch.602696312b3f@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/602696312b3f12af43a0711496560a71274bb2e6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftCollectionsConfig.cmake        | 21 ++++++
 .../by-name/sw/swift-collections/package.nix  | 75 +++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake
new file mode 100644
index 000000000000..6847ed976e5c
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake
@@ -0,0 +1,21 @@
+set(CollectionModules
+    _RopeModule
+    BasicContainers
+    BitCollections
+    Collections
+    ContainersPreview
+    DequeModule
+    HashTreeCollections
+    HeapModule
+    InternalCollectionsUtilities
+    OrderedCollections
+    TrailingElementsModule
+)
+
+foreach(CollectionModule ${CollectionModules})
+    add_library(SwiftCollections::${CollectionModule} @buildType@ IMPORTED)
+    set_target_properties(SwiftCollections::${CollectionModule} PROPERTIES
+        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${CollectionModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+        INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
+    )
+endforeach()
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/package.nix
new file mode 100644
index 000000000000..b9ba08469736
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-collections/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  stdenv,
+  swift-minimal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-collections";
+  version = "1.6.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "swift-collections";
+    tag = finalAttrs.version;
+    hash = "sha256-oLYfOxB4CGH5tTkNOi0IX3iHTO64YBoaFyu+/1I5HNE=";
+  };
+
+  postPatch = ''
+    substituteInPlace cmake/modules/SwiftSupport.cmake \
+      --replace-fail '    DESTINATION lib' "DESTINATION ''${!outputDev}/lib" \
+      --replace-fail 'lib/''${swift}/''${COLLECTIONS_PLATFORM}$<$<BOOL:''${COLLECTIONS_INSTALL_ARCH_SUBDIR}>:/''${COLLECTIONS_ARCH}>' \''${CMAKE_INSTALL_LIBDIR}
+  '';
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    # Defaults to not building shared libs on Linux.
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift-minimal
+  ];
+
+  postInstall = ''
+    moveToOutput lib/swift "''${!outputDev}"
+    moveToOutput lib/swift_static "''${!outputDev}"
+
+    # Install CMake config file for the Swift Collections library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftCollections"
+    substitute ${./files/SwiftCollectionsConfig.cmake} "''${!outputDev}/lib/cmake/SwiftCollections/SwiftCollectionsConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@include@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/apple/swift-collections";
+    description = "Commonly used data structures for Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
