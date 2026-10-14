From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/82] swiftPackages.swift-driver: only define targets once
Date: Wed, 14 Oct 2026 12:57:41 +0000
Message-ID: <574002.patch.e2beac5dab4e@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/e2beac5dab4e5dadc136072373bb67bbe806b75a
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
