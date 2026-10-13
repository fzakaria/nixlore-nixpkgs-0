From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/54] swiftPackages.swift-driver: only define targets once
Date: Tue, 13 Oct 2026 03:50:16 +0000
Message-ID: <573476.patch.969fac9e9725@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/969fac9e9725a59a23938f71471a2017a584af84
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-driver/files/SwiftDriverConfig.cmake    | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake
index 02cc584e3d9e..58185dedb1fb 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake
@@ -1,5 +1,7 @@
-add_library(SwiftDriver @buildType@ IMPORTED)
-set_target_properties(SwiftDriver PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftDriver${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET SwiftDriver)
+    add_library(SwiftDriver @buildType@ IMPORTED)
+    set_target_properties(SwiftDriver PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftDriver${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
+    )
+endif ()
