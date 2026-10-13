From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/54] swiftPackages.swift-tools-support-core: only define targets once
Date: Tue, 13 Oct 2026 03:50:32 +0000
Message-ID: <573476.patch.b13e5336c017@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/b13e5336c0176423734c0e3239af9f9e33449eb6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/TSCConfig.cmake                     | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-support-core/files/TSCConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-tools-support-core/files/TSCConfig.cmake
index aaf13a84c523..088192db6e13 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-tools-support-core/files/TSCConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-tools-support-core/files/TSCConfig.cmake
@@ -1,11 +1,15 @@
-add_library(TSCBasic @buildType@ IMPORTED)
-set_target_properties(TSCBasic PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftToolsSupport${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET TSCBasic)
+    add_library(TSCBasic @buildType@ IMPORTED)
+    set_target_properties(TSCBasic PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftToolsSupport${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
+    )
+endif ()
 
-add_library(TSCUtility @buildType@ IMPORTED)
-set_target_properties(TSCUtility PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftToolsSupport${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET TSCUtility)
+    add_library(TSCUtility @buildType@ IMPORTED)
+    set_target_properties(TSCUtility PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftToolsSupport${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
+    )
+endif ()
