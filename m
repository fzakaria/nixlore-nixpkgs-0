From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/54] swiftPackages.swift-system: only define targets once
Date: Tue, 13 Oct 2026 03:50:27 +0000
Message-ID: <573476.patch.29f424655e88@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/29f424655e8873e948a713c58815afc37c1ab9d5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftSystemConfig.cmake             | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/files/SwiftSystemConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-system/files/SwiftSystemConfig.cmake
index cbf2d99fe6f2..6535fb748fba 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-system/files/SwiftSystemConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-system/files/SwiftSystemConfig.cmake
@@ -1,11 +1,15 @@
-add_library(CSystem STATIC IMPORTED)
-set_target_properties(CSystem PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}CSystem${CMAKE_STATIC_LIBRARY_SUFFIX}"
-)
+if (NOT TARGET CSystem)
+    add_library(CSystem STATIC IMPORTED)
+    set_target_properties(CSystem PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}CSystem${CMAKE_STATIC_LIBRARY_SUFFIX}"
+    )
+endif ()
 
-add_library(SwiftSystem::SystemPackage STATIC IMPORTED)
-set_target_properties(SwiftSystem::SystemPackage PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}SystemPackage${CMAKE_STATIC_LIBRARY_SUFFIX}"
-    INTERFACE_LINK_LIBRARIES CSystem
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift_static/@swiftPlatform@"
-)
+if (NOT TARGET SwiftSystem::SystemPackage)
+    add_library(SwiftSystem::SystemPackage STATIC IMPORTED)
+    set_target_properties(SwiftSystem::SystemPackage PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}SystemPackage${CMAKE_STATIC_LIBRARY_SUFFIX}"
+            INTERFACE_LINK_LIBRARIES CSystem
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift_static/@swiftPlatform@"
+    )
+endif ()
