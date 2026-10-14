From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/82] swiftPackages.swift-corelibs-libdispatch: only define targets once
Date: Wed, 14 Oct 2026 12:57:39 +0000
Message-ID: <574002.patch.510f1fbc3068@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/510f1fbc3068a650763a26e6f1111e4a791fc88d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/dispatchConfig.cmake                | 41 +++++++++++--------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/files/dispatchConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/files/dispatchConfig.cmake
index 514017631268..972ee66dcb1b 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/files/dispatchConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/files/dispatchConfig.cmake
@@ -1,20 +1,25 @@
-add_library(BlocksRuntime @buildType@ IMPORTED)
-set_target_properties(BlocksRuntime PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}BlocksRuntime${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-)
+if (NOT TARGET BlocksRuntime)
+    add_library(BlocksRuntime @buildType@ IMPORTED)
+    set_target_properties(BlocksRuntime PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}BlocksRuntime${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    )
+endif ()
 
-add_library(dispatch @buildType@ IMPORTED)
-set_target_properties(dispatch PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}dispatch${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-)
+if (NOT TARGET dispatch)
+    add_library(dispatch @buildType@ IMPORTED)
+    set_target_properties(dispatch PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}dispatch${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    )
+    set_target_properties(dispatch PROPERTIES
+            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
+            INTERFACE_LINK_LIBRARIES "BlocksRuntime"
+    )
+endif ()
 
-set_target_properties(dispatch PROPERTIES
-    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
-    INTERFACE_LINK_LIBRARIES "BlocksRuntime"
-)
-
-add_library(swiftDispatch @buildType@ IMPORTED)
-set_target_properties(swiftDispatch PROPERTIES
-    IMPORTED_LOCATION "@out-swift@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}swiftDispatch${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@dev-swift@/lib/swift;@dev-swift@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET swiftDispatch)
+    add_library(swiftDispatch @buildType@ IMPORTED)
+    set_target_properties(swiftDispatch PROPERTIES
+            IMPORTED_LOCATION "@out-swift@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}swiftDispatch${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@dev-swift@/lib/swift;@dev-swift@/lib/swift/@swiftPlatform@"
+    )
+endif ()
