From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] swiftPackages.swift-foundation: add imports needed after Glibc upgrade
Date: Mon, 28 Sep 2026 12:54:32 +0000
Message-ID: <567863.patch.847a2695a57b@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/847a2695a57bb017ad86f4d05b172dbcf854f7da
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/swift-foundation/package.nix   |  2 +
 .../patches/0003-Add-missing-imports.patch    | 68 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/0003-Add-missing-imports.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
index 2dff1dbf304b..6debc19bdf6a 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./patches/0001-gnu-install-dirs.patch
     ./patches/0002-Devendor-SwiftFoundationICU.patch
+    # This is needed after the Glibc 2.44 upgrade.
+    ./patches/0003-Add-missing-imports.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/0003-Add-missing-imports.patch b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/0003-Add-missing-imports.patch
new file mode 100644
index 000000000000..5e01d65b4343
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/patches/0003-Add-missing-imports.patch
@@ -0,0 +1,68 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 24 Sep 2026 15:51:35 -0400
+Subject: [PATCH 3/3] Add missing imports
+
+This is apparently needed after updating to Glibc 2.44.
+---
+ Sources/FoundationEssentials/Date.swift                         | 2 ++
+ .../FoundationEssentials/FileManager/FileManager+Basics.swift   | 2 ++
+ Sources/FoundationEssentials/URL/URL.swift                      | 2 ++
+ Sources/FoundationEssentials/URL/URL_Swift.swift                | 2 ++
+ 4 files changed, 8 insertions(+)
+
+diff --git a/Sources/FoundationEssentials/Date.swift b/Sources/FoundationEssentials/Date.swift
+index 4db2a736..30496a7f 100644
+--- a/Sources/FoundationEssentials/Date.swift
++++ b/Sources/FoundationEssentials/Date.swift
+@@ -24,6 +24,8 @@ import WinSDK
+ @preconcurrency import WASILibc
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if !FOUNDATION_FRAMEWORK
+ @available(macOS 10.10, iOS 8.0, watchOS 2.0, tvOS 9.0, *)
+ public typealias TimeInterval = Double
+diff --git a/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift b/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift
+index 31447649..0b31240b 100644
+--- a/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift
++++ b/Sources/FoundationEssentials/FileManager/FileManager+Basics.swift
+@@ -25,6 +25,8 @@ import WinSDK
+ @preconcurrency import WASILibc
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if FOUNDATION_FRAMEWORK
+ internal import Foundation_Private
+ #endif
+diff --git a/Sources/FoundationEssentials/URL/URL.swift b/Sources/FoundationEssentials/URL/URL.swift
+index 61285c4a..8e60070b 100644
+--- a/Sources/FoundationEssentials/URL/URL.swift
++++ b/Sources/FoundationEssentials/URL/URL.swift
+@@ -13,6 +13,8 @@
+ public struct URLResourceKey {}
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if FOUNDATION_FRAMEWORK
+ internal import _ForSwiftFoundation
+ internal import CoreFoundation_Private.CFURL
+diff --git a/Sources/FoundationEssentials/URL/URL_Swift.swift b/Sources/FoundationEssentials/URL/URL_Swift.swift
+index 7da7365e..2ea7d122 100644
+--- a/Sources/FoundationEssentials/URL/URL_Swift.swift
++++ b/Sources/FoundationEssentials/URL/URL_Swift.swift
+@@ -24,6 +24,8 @@ import WinSDK
+ @preconcurrency import WASILibc
+ #endif
+ 
++internal import _FoundationCShims
++
+ #if canImport(os)
+ internal import os
+ #endif
+-- 
+2.54.0
+
