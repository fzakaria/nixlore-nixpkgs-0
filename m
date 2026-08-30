From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] swiftPackages_ng: add compatibility aliases for old package names
Date: Sun, 30 Aug 2026 03:43:17 +0000
Message-ID: <557896.patch.f5d5cdf9e7ad@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f5d5cdf9e7ad8169f5eb635792d5ab2d482d87f6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/swift-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 7cbbb2492ac6..7ab1d3c41fd7 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -111,5 +111,12 @@ makeScopeWithSplicing' {
   f = lib.extends autoCalledPackages (self: {
     stdenv = clangStdenv;
     swift_release = "6.2.4";
+
+    # Compatibility aliases for the old Swift packaging.
+    swift-unwrapped = self.swift;
+    swiftNoSwiftDriver = self.swift.override { swift-driver = null; };
+    Dispatch = self.swift-corelibs-libdispatch;
+    Foundation = self.swift-corelibs-foundation;
+    XCTest = self.swift-corelibs-xctest;
   });
 }
