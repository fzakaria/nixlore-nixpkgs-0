From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/82] swiftPackages.swift-asn1: only define targets once
Date: Wed, 14 Oct 2026 12:57:32 +0000
Message-ID: <574002.patch.292ebe566b77@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/292ebe566b77353db7399427bcd133c5c8a38b3e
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
