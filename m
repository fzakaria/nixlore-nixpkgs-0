From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/82] swiftPackages.swift-build: only define targets once
Date: Wed, 14 Oct 2026 12:57:33 +0000
Message-ID: <574002.patch.bb50badd1881@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/bb50badd188144d6da0e329ffc03a9dad2ca7395
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift-build/files/SwiftBuildConfig.cmake  | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/files/SwiftBuildConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-build/files/SwiftBuildConfig.cmake
index e3eccaa4f08b..373807f9ddb3 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/files/SwiftBuildConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/files/SwiftBuildConfig.cmake
@@ -1,11 +1,14 @@
-add_library(SwiftBuild::SwiftBuild @buildType@ IMPORTED)
-set_target_properties(SwiftBuild::SwiftBuild PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftBuild${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@include@/include;@include@/lib/swift/@swiftPlatform@"
+set(SwiftBuildModules
+        SwiftBuild
+        SWBBuildService
 )
 
-add_library(SwiftBuild::SWBBuildService @buildType@ IMPORTED)
-set_target_properties(SwiftBuild::SWBBuildService PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SWBBuildService${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@include@/include;@include@/lib/swift/@swiftPlatform@"
-)
+foreach (SwiftBuildModule ${SwiftBuildModules})
+    if (NOT TARGET SwiftBuild::${SwiftBuildModule})
+        add_library(SwiftBuild::${SwiftBuildModule} @buildType@ IMPORTED)
+        set_target_properties(SwiftBuild::${SwiftBuildModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${SwiftBuildModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@include@/include;@include@/lib/swift/@swiftPlatform@"
+        )
+    endif ()
+endforeach ()
