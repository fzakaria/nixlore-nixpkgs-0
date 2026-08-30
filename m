From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] swiftPackages_ng: add private libtool helper package
Date: Sun, 30 Aug 2026 03:42:30 +0000
Message-ID: <557896.patch.3b1f177f71c8@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/3b1f177f71c81218b4e2d4c81772fc88e6636f8e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many Swift packages on Darwin require using its `libtool` to link
libraries. The upstream LLVM version is compatible enough for our needs,
so we use that one instead of the one from cctools, which should help
with future work to enable Linux to Darwin cross-compilation.
---
 pkgs/top-level/swift-packages.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 92af07ef9448..f6d3cbd235d8 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -12,12 +12,28 @@ in
   generateSplicesForMkScope,
   llvmPackages,
   makeScopeWithSplicing',
+  stdenvNoCC,
   otherSplices ? generateSplicesForMkScope "swiftPackages_ng",
 }:
 
 makeScopeWithSplicing' {
   inherit otherSplices;
-  extra = self: {
+  extra =
+    self:
+    let
+      llvm_libtool = stdenvNoCC.mkDerivation {
+        pname = "libtool";
+        version = lib.getVersion llvmPackages.llvm;
+
+        buildCommand = ''
+          mkdir -p "$out/bin"
+          ln -s ${lib.getExe' llvmPackages.llvm "llvm-libtool-darwin"} "$out/bin/libtool"
+        '';
+      };
+    in
+    {
+      inherit llvm_libtool;
+
       llvmPackages_upstream = llvmPackages;
 
       swift_sources = swift_sources_6_2;
