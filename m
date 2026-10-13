From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/54] swiftPackages.swift-asn1: only define targets once
Date: Tue, 13 Oct 2026 03:50:07 +0000
Message-ID: <573476.patch.5d78c76fb56d@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/5d78c76fb56d1eee636e8ced8efeda7ddf6130b2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-asn1/files/SwiftASN1Config.cmake        | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake
index ddcb6b154d6d..20452a9fde2e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake
@@ -1,5 +1,7 @@
-add_library(SwiftASN1 @buildType@ IMPORTED)
-set_target_properties(SwiftASN1 PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftASN1${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET SwiftASN1)
+    add_library(SwiftASN1 @buildType@ IMPORTED)
+    set_target_properties(SwiftASN1 PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftASN1${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
+    )
+endif ()
