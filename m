From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/82] swiftPackages.swift-corelibs-foundation: only define targets once
Date: Wed, 14 Oct 2026 12:57:36 +0000
Message-ID: <574002.patch.2ddbb2690d05@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/2ddbb2690d052e30a1fd9e094232eb4ed01053c7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/FoundationConfig.cmake              | 40 ++++++++-----------
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake
index 159354b71c3e..f96c1153e4a1 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake
@@ -1,25 +1,19 @@
-if (NOT TARGET _FoundationICU)
-    find_package(_FoundationICU)
-endif ()
-
-if (NOT TARGET SwiftCollections::_RopeModule)
-    find_package(SwiftCollections)
-endif ()
+find_package(_FoundationICU)
+find_package(SwiftCollections)
+find_package(SwiftFoundation)
 
-if (NOT TARGET FoundationEssentials)
-    find_package(SwiftFoundation)
+if (NOT TARGET Foundation)
+    add_library(Foundation @buildType@ IMPORTED)
+    set_target_properties(Foundation PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}Foundation${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift;@dev@/lib/swift/@swiftPlatform@"
+    )
+    target_link_libraries(FoundationEssentials INTERFACE
+            _FoundationICU
+            FoundationEssentials
+            FoundationInternationalization
+            SwiftCollections::_RopeModule
+            SwiftCollections::InternalCollectionsUtilities
+            SwiftCollections::OrderedCollections
+    )
 endif ()
-
-add_library(Foundation @buildType@ IMPORTED)
-set_target_properties(Foundation PROPERTIES
-        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}Foundation${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift;@dev@/lib/swift/@swiftPlatform@"
-)
-target_link_libraries(FoundationEssentials INTERFACE
-        _FoundationICU
-        FoundationEssentials
-        FoundationInternationalization
-        SwiftCollections::_RopeModule
-        SwiftCollections::InternalCollectionsUtilities
-        SwiftCollections::OrderedCollections
-)
