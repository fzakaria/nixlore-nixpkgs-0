From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] swiftPackages_ng: add private alias for upstream LLVM
Date: Sun, 30 Aug 2026 03:42:29 +0000
Message-ID: <557896.patch.f15734cf5461@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f15734cf5461166518497224b3b3df56daa2d025
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While Swift requires its own fork for libclang and libLLVM, it can work
with upstream LLVM tools. When possible, we want to use them. This alias
facilitates that. The name was chosen to avoid clashing with the name of
the Swift LLVM fork’s package set.
---
 pkgs/top-level/swift-packages.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index b19baadfd093..92af07ef9448 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -10,6 +10,7 @@ in
   lib,
   clangStdenv,
   generateSplicesForMkScope,
+  llvmPackages,
   makeScopeWithSplicing',
   otherSplices ? generateSplicesForMkScope "swiftPackages_ng",
 }:
@@ -17,8 +18,10 @@ in
 makeScopeWithSplicing' {
   inherit otherSplices;
   extra = self: {
-    swift_sources = swift_sources_6_2;
-  };
+      llvmPackages_upstream = llvmPackages;
+
+      swift_sources = swift_sources_6_2;
+    };
   f = lib.extends autoCalledPackages (self: {
     stdenv = clangStdenv;
     swift_release = "6.2.4";
