From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/82] swiftPacakges.swift-tools-protocols: only define targets once
Date: Wed, 14 Oct 2026 12:57:56 +0000
Message-ID: <574002.patch.526556149085@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/526556149085827b31f9d34bca67b161aa46260c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftToolsProtocolsConfig.cmake        | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/files/SwiftToolsProtocolsConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/files/SwiftToolsProtocolsConfig.cmake
index 2cd95e6cba30..7e621f09aaa1 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/files/SwiftToolsProtocolsConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-tools-protocols/files/SwiftToolsProtocolsConfig.cmake
@@ -8,10 +8,12 @@ set(ProtocolsModules
         ToolsProtocolsSwiftExtensions
 )
 
-foreach(ProtocolsModule ${ProtocolsModules})
-    add_library(SwiftToolsProtocols::${ProtocolsModule} @buildType@ IMPORTED)
-    set_target_properties(SwiftToolsProtocols::${ProtocolsModule} PROPERTIES
-            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${ProtocolsModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-            INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
-    )
-endforeach()
+foreach (ProtocolsModule ${ProtocolsModules})
+    if (NOT TARGET SwiftToolsProtocols::${ProtocolsModule})
+        add_library(SwiftToolsProtocols::${ProtocolsModule} @buildType@ IMPORTED)
+        set_target_properties(SwiftToolsProtocols::${ProtocolsModule} PROPERTIES
+                IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}${ProtocolsModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+                INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
+        )
+    endif ()
+endforeach ()
