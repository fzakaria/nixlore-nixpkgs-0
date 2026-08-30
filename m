From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] swiftPackages_ng: warn on use of deprecated aliases
Date: Sun, 30 Aug 2026 03:43:55 +0000
Message-ID: <557896.patch.447ed2aef2ee@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/447ed2aef2ee4836aed8ee1861f1b319ac59efb8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/swift-packages.nix | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 7ab1d3c41fd7..b5339f4f3826 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -45,6 +45,7 @@ in
 
 {
   lib,
+  config,
   clangStdenv,
   generateSplicesForMkScope,
   llvmPackages,
@@ -108,15 +109,22 @@ makeScopeWithSplicing' {
 
       swift_sources = swift_sources_6_2;
     };
-  f = lib.extends autoCalledPackages (self: {
-    stdenv = clangStdenv;
-    swift_release = "6.2.4";
-
-    # Compatibility aliases for the old Swift packaging.
-    swift-unwrapped = self.swift;
-    swiftNoSwiftDriver = self.swift.override { swift-driver = null; };
-    Dispatch = self.swift-corelibs-libdispatch;
-    Foundation = self.swift-corelibs-foundation;
-    XCTest = self.swift-corelibs-xctest;
-  });
+  f = lib.extends autoCalledPackages (
+    self:
+    {
+      stdenv = clangStdenv;
+      swift_release = "6.2.4";
+    }
+    // lib.optionalAttrs config.allowAliases {
+      # Compatibility aliases for the old Swift packaging.
+      swift-unwrapped = lib.warnOnInstantiate "Swift is no longer wrapped. Use `swift` directly." self.swift;
+      swiftNoSwiftDriver =
+        lib.warnOnInstantiate
+          "swiftNoSwiftDriver is an alias. Override `swift` and set `swift-driver` to `null` instead."
+          (self.swift.override { swift-driver = null; });
+      Dispatch = lib.warnOnInstantiate "Dispatch has been renamed to swift-corelibs-libdispatch. It is also now included in the default Swift SDK and no longer needs referenced as a separate package." self.swift-corelibs-libdispatch;
+      Foundation = lib.warnOnInstantiate "Foundation has been renamed to swift-corelibs-foundation. It is also now included in the default Swift SDK and no longer needs referenced as a separate package." self.swift-corelibs-foundation;
+      XCTest = lib.warnOnInstantiate "XCTest has been renamed to swift-corelibs-xctest. It is also now included in the default Swift SDK and no longer needs referenced as a separate package." self.swift-corelibs-xctest;
+    }
+  );
 }
