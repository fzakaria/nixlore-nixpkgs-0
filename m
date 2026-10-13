From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/54] swiftpm: add CMake files for using it as a library
Date: Tue, 13 Oct 2026 03:50:01 +0000
Message-ID: <573476.patch.190dcdd72c8d@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/190dcdd72c8d43656832ab543d76cf1dd2fcc2e5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swiftpm/files/SwiftPMConfig.cmake      | 83 +++++++++++++++++++
 .../swift/by-name/sw/swiftpm/package.nix      | 79 ++++++++++++------
 2 files changed, 138 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/files/SwiftPMConfig.cmake

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/files/SwiftPMConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swiftpm/files/SwiftPMConfig.cmake
new file mode 100644
index 000000000000..ea42a2dc4a73
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/files/SwiftPMConfig.cmake
@@ -0,0 +1,83 @@
+set(SwiftPMModules
+        _AsyncFileSystem
+        Basics
+        Build
+        Commands
+        CoreCommands
+        DriverSupport
+        PackageCollections
+        PackageCollectionsCommand
+        PackageCollectionsModel
+        PackageCollectionsSigning
+        PackageGraph
+        PackageLoading
+        PackageModel
+        PackageRegistryCommand
+        QueryEngine
+        SPMBuildCore
+        SourceControl
+        SwiftBuildSupport
+        SwiftSDKCommand
+        Workspace
+)
+
+foreach (SwiftPMModule ${SwiftPMModules})
+    if (NOT TARGET ${SwiftPMModule})
+        add_library(${SwiftPMModule} @buildType@ IMPORTED)
+        set_target_properties(${SwiftPMModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${SwiftPMModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
+        )
+    endif ()
+endforeach ()
+
+
+set(SwiftPMManifestModules
+        CompilerPluginSupport
+        PackageDescription
+)
+
+foreach (SwiftPMModule ${SwiftPMManifestModules})
+    if (NOT TARGET ${SwiftPMModule})
+        add_library(${SwiftPMModule} @buildType@ IMPORTED)
+        set_target_properties(${SwiftPMModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/swift/@swiftPlatform@/pm/ManifestAPI/${CMAKE_@buildType@_LIBRARY_PREFIX}${SwiftPMModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@lib@/lib/swift/@swiftPlatform@/pm/ManifestAPI"
+        )
+    endif ()
+endforeach ()
+
+set(SwiftPMPluginModules
+        PackagePlugin
+)
+
+
+foreach (SwiftPMModule ${SwiftPMPluginModules})
+    if (NOT TARGET ${SwiftPMModule})
+        add_library(${SwiftPMModule} @buildType@ IMPORTED)
+        set_target_properties(${SwiftPMModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/swift/@swiftPlatform@/pm/PluginAPI/${CMAKE_@buildType@_LIBRARY_PREFIX}${SwiftPMModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@lib@/lib/swift/@swiftPlatform@/pm/PluginAPI"
+        )
+    endif ()
+endforeach ()
+
+
+set(SwiftPMStaticModules
+        LLBuildManifest
+        PackageFingerprint
+        PackageRegistry
+        PackageSigning
+        SourceKitLSPAPI
+        SPMLLBuild
+)
+
+foreach (SwiftPMModule ${SwiftPMStaticModules})
+    if (NOT TARGET ${SwiftPMModule})
+        add_library(${SwiftPMModule} STATIC IMPORTED)
+        set_target_properties(${SwiftPMModule} PROPERTIES
+                IMPORTED_LOCATION "@dev@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}${SwiftPMModule}${CMAKE_STATIC_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift_static/@swiftPlatform@"
+        )
+    endif ()
+endforeach ()
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index 6d6cc2be089d..b951c255c6c2 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -46,6 +46,8 @@ let
     swift-tools-support-core
   ];
 
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+
   swift' = swift.override {
     enableRepl = false;
   };
@@ -147,30 +149,59 @@ stdenv.mkDerivation (finalAttrs: {
     swift-tools-support-core
   ];
 
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Replace `@rpath` with absolute paths on Darwin. For some reason, this isn’t always done during installation.
-      # `fixDarwinDylibNames` doesn’t work either.
-      IFS= readarray -d "" dylibs < <(find "$out" -type f -and -name '*.dylib' -print0)
-      declare -a mappings
-
-      for dylib in "''${dylibs[@]}"; do
-        mappings+=(-change "@rpath/$(basename "$dylib")" "$dylib")
-      done
-
-      for dylib in "''${dylibs[@]}"; do
-        install_name_tool "$dylib" ''${mappings[@]}
-      done
-    ''
-    + lib.optionalString stdenv.hostPlatform.isElf ''
-      for output in "''${outputs[@]}"; do
-        while IFS= read -d "" f; do
-          if isELF "$f"; then
-            patchelf --add-rpath ${lib.escapeShellArg rpaths} "$f"
-          fi
-        done < <(find "$output" -type f -print0)
-      done
-    '';
+  postInstall = ''
+    declare -a staticLibs=(
+      LLBuildManifest
+      PackageFingerprint
+      PackageRegistry
+      PackageSigning
+      SourceKitLSPAPI
+      SPMLLBuild
+    )
+
+    # Install the swiftmodules.
+    mkdir -p "''${!outputDev}/lib/swift/${swiftPlatform}" "''${!outputDev}/lib/swift_static/${swiftPlatform}"
+    for f in "''${staticLibs[@]}"; do
+      mv -v swift/$f.swiftmodule "''${!outputDev}/lib/swift_static/${swiftPlatform}"
+    done
+    cp -v swift/*.swiftmodule "''${!outputDev}/lib/swift/${swiftPlatform}"
+
+    # Install the static libraries.
+    for f in "''${staticLibs[@]}"; do
+      cp -v lib/lib$f${stdenv.hostPlatform.extensions.staticLibrary} "''${!outputDev}/lib"
+    done
+
+    # Install CMake config file for the SwiftPM library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftPM"
+    substitute ${./files/SwiftPMConfig.cmake} "''${!outputDev}/lib/cmake/SwiftPM/SwiftPMConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@dev@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Replace `@rpath` with absolute paths on Darwin. For some reason, this isn’t always done during installation.
+    # `fixDarwinDylibNames` doesn’t work either.
+    IFS= readarray -d "" dylibs < <(find "$out" -type f -and -name '*.dylib' -print0)
+    declare -a mappings
+
+    for dylib in "''${dylibs[@]}"; do
+      mappings+=(-change "@rpath/$(basename "$dylib")" "$dylib")
+    done
+
+    for dylib in "''${dylibs[@]}"; do
+      install_name_tool "$dylib" ''${mappings[@]}
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isElf ''
+    for output in "''${outputs[@]}"; do
+      while IFS= read -d "" f; do
+        if isELF "$f"; then
+          patchelf --add-rpath ${lib.escapeShellArg rpaths} "$f"
+        fi
+      done < <(find "$output" -type f -print0)
+    done
+  '';
 
   passthru.tests = lib.packagesFromDirectoryRecursive {
     inherit callPackage;
