From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/82] swiftPackages.swift-foundation: only define targets once
Date: Wed, 14 Oct 2026 12:57:47 +0000
Message-ID: <574002.patch.cb831851bf3d@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/cb831851bf3d50fcc8afe7d5a2e87a44314dfa7e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftFoundationConfig.cmake         | 37 +++++++++----------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
index e7c671a2c516..b3170dbb6d2f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
@@ -1,23 +1,22 @@
-if (NOT TARGET SwiftCollections::_RopeModule)
-    find_package(SwiftCollections)
-endif()
-
-add_library(FoundationEssentials @buildType@ IMPORTED)
-set_target_properties(FoundationEssentials PROPERTIES
-        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationEssentials${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift;@dev@/lib/swift/@swiftPlatform@"
-)
+find_package(SwiftCollections)
 
-if (NOT TARGET _FoundationICU)
-    find_package(_FoundationICU)
+if(NOT TARGET FoundationEssentials)
+    add_library(FoundationEssentials @buildType@ IMPORTED)
+    set_target_properties(FoundationEssentials PROPERTIES
+            IMPORTED_LOCATION "@dev@/lib/swift/@swiftPlatform@/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationEssentials${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift;@dev@/lib/swift/@swiftPlatform@"
+    )
 endif()
 
-add_library(FoundationInternationalization @buildType@ IMPORTED)
-set_target_properties(FoundationInternationalization PROPERTIES
-        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationInternationalization${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
-)
+find_package(_FoundationICU)
 
-target_link_libraries(FoundationEssentials INTERFACE
-        _FoundationICU
-)
+if(NOT TARGET FoundationInternationalization)
+    add_library(FoundationInternationalization @buildType@ IMPORTED)
+    set_target_properties(FoundationInternationalization PROPERTIES
+            IMPORTED_LOCATION "@dev@/lib/swift/@swiftPlatform@/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationInternationalization${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
+    )
+    target_link_libraries(FoundationEssentials INTERFACE
+            _FoundationICU
+    )
+endif()
