From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/82] swiftPackages.swift-syntax: only define targets once
Date: Wed, 14 Oct 2026 12:57:51 +0000
Message-ID: <574002.patch.9b575457104b@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/9b575457104b95216d2d6dfe4c89d4db8d8135f0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift-syntax/files/SwiftSyntaxConfig.cmake | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
index a4f5c843f0fd..63f90c88fcbd 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
@@ -1,11 +1,13 @@
 set(SyntaxModules
-    @syntaxModules@
+        @syntaxModules@
 )
 
-foreach(SyntaxModule ${SyntaxModules})
-    add_library(SwiftSyntax::${SyntaxModule} @buildType@ IMPORTED)
-    set_target_properties(SwiftSyntax::${SyntaxModule} PROPERTIES
-        IMPORTED_LOCATION "@lib@/lib/swift/host/${CMAKE_@buildType@_LIBRARY_PREFIX}${SyntaxModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/host"
-    )
-endforeach()
+foreach (SyntaxModule ${SyntaxModules})
+    if (NOT TARGET SwiftSyntax::${SyntaxModule})
+        add_library(SwiftSyntax::${SyntaxModule} @buildType@ IMPORTED)
+        set_target_properties(SwiftSyntax::${SyntaxModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/swift/host/${CMAKE_@buildType@_LIBRARY_PREFIX}${SyntaxModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/host"
+        )
+    endif ()
+endforeach ()
