From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/54] swiftPackages.swift-collections: only define targets once
Date: Tue, 13 Oct 2026 03:50:10 +0000
Message-ID: <573476.patch.7ea44ba21d9a@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/7ea44ba21d9afb9bd56f73d7b6f926b63c394227
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftCollectionsConfig.cmake        | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake
index 6847ed976e5c..31bb4118181b 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-collections/files/SwiftCollectionsConfig.cmake
@@ -1,21 +1,23 @@
 set(CollectionModules
-    _RopeModule
-    BasicContainers
-    BitCollections
-    Collections
-    ContainersPreview
-    DequeModule
-    HashTreeCollections
-    HeapModule
-    InternalCollectionsUtilities
-    OrderedCollections
-    TrailingElementsModule
+        _RopeModule
+        BasicContainers
+        BitCollections
+        Collections
+        ContainersPreview
+        DequeModule
+        HashTreeCollections
+        HeapModule
+        InternalCollectionsUtilities
+        OrderedCollections
+        TrailingElementsModule
 )
 
-foreach(CollectionModule ${CollectionModules})
-    add_library(SwiftCollections::${CollectionModule} @buildType@ IMPORTED)
-    set_target_properties(SwiftCollections::${CollectionModule} PROPERTIES
-        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${CollectionModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-        INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
-    )
-endforeach()
+foreach (CollectionModule ${CollectionModules})
+    if (NOT TARGET SwiftCollections::${CollectionModule})
+        add_library(SwiftCollections::${CollectionModule} @buildType@ IMPORTED)
+        set_target_properties(SwiftCollections::${CollectionModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${CollectionModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
+        )
+    endif ()
+endforeach ()
