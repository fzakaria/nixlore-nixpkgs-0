From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/82] swiftPackages.swift-collections: only define targets once
Date: Wed, 14 Oct 2026 12:57:35 +0000
Message-ID: <574002.patch.6f22a26dbbee@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/6f22a26dbbee0c90585432463625e5f5a4d05e39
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
