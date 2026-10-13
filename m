From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/54] swiftPackages.swift-argument-parser: only define targets once
Date: Tue, 13 Oct 2026 03:50:06 +0000
Message-ID: <573476.patch.1fe656fd226b@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/1fe656fd226b54931bd4e589a10addf3f015bef2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/ArgumentParserConfig.cmake                 | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake
index d2fa30ba8493..5caf9b2bc86b 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake
@@ -1,5 +1,7 @@
-add_library(ArgumentParser @buildType@ IMPORTED)
-set_target_properties(ArgumentParser PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}ArgumentParser${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@;@include@/lib/swift_static/@swiftPlatform@"
-)
+if (NOT TARGET ArgumentParser)
+    add_library(ArgumentParser @buildType@ IMPORTED)
+    set_target_properties(ArgumentParser PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}ArgumentParser${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@;@include@/lib/swift_static/@swiftPlatform@"
+    )
+endif ()
