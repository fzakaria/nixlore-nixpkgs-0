From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/54] swiftPacakges.swift-tools-protocols: only define targets once
Date: Tue, 13 Oct 2026 03:50:31 +0000
Message-ID: <573476.patch.34fc5eb77cee@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/34fc5eb77ceee1bdb47ab5ea5d741fc3b8293c55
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
