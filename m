From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/54] swiftPackages.swift-llbuild: only define targets once
Date: Tue, 13 Oct 2026 03:50:25 +0000
Message-ID: <573476.patch.9e41a3002c0a@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/9e41a3002c0a72e0c5a2594f494a6882cb4eb3b1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift-llbuild/files/LLBuildConfig.cmake   | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake
index 5b32819de214..4f0c04e7fc7d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake
@@ -1,11 +1,15 @@
-add_library(llbuild STATIC IMPORTED)
-set_target_properties(llbuild PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}llbuild${CMAKE_STATIC_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
-)
+if (NOT TARGET llbuild)
+    add_library(llbuild STATIC IMPORTED)
+    set_target_properties(llbuild PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}llbuild${CMAKE_STATIC_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
+    )
+endif ()
 
-add_library(llbuildSwift @buildType@ IMPORTED)
-set_target_properties(llbuildSwift PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}llbuildSwift${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET llbuildSwift)
+    add_library(llbuildSwift @buildType@ IMPORTED)
+    set_target_properties(llbuildSwift PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}llbuildSwift${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
+    )
+endif ()
