From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/82] swiftPackages.swift-certificates: only define targets once
Date: Wed, 14 Oct 2026 12:57:34 +0000
Message-ID: <574002.patch.4472405692a6@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/4472405692a660530069fa7349ef9865ec078fbf
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftCertificatesConfig.cmake              | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake
index 702338ff038b..b507732e0973 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake
@@ -1,5 +1,7 @@
-add_library(X509 @buildType@ IMPORTED)
-set_target_properties(X509 PROPERTIES
-    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}X509${CMAKE_@buildType@_LIBRARY_SUFFIX}"
-    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
-)
+if (NOT TARGET X509)
+    add_library(X509 @buildType@ IMPORTED)
+    set_target_properties(X509 PROPERTIES
+            IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}X509${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+            INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
+    )
+endif ()
