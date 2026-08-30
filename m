From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] swiftPackages.swift_release: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:25 +0000
Message-ID: <557896.patch.cf87abba340a@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/cf87abba340a849b0c0986e213babaa37a8af04f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift toolchain contains libraries and tools that are versioned
together. Building a toolchain containing mixed versions of these is not
supported by upstream and may not even build at all. However, we want to
build these separately when possible, so introduce `swift_release` and
`swift_sources` to capture this toolchain requirement.

Note that there is an exception to this versioning scheme. The Swift
toolchain depends on packages that are developed independently of the
toolchain (such as Swift Argument Parser and Swift Collections). These
can (and will be) updated independently of the toolchain.
---
 pkgs/development/compilers/swift_ng/sources-6.2.json |  2 ++
 pkgs/top-level/swift-packages.nix                    | 11 ++++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/swift_ng/sources-6.2.json

diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
new file mode 100644
index 000000000000..2c63c0851048
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -0,0 +1,2 @@
+{
+}
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 42f30babff2d..889db69e582d 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -1,3 +1,9 @@
+let
+  swift_sources_6_2 = builtins.fromJSON (
+    builtins.readFile ../development/compilers/swift_ng/sources-6.2.json
+  );
+in
+
 {
   lib,
   clangStdenv,
@@ -8,8 +14,11 @@
 
 makeScopeWithSplicing' {
   inherit otherSplices;
-  extra = self: { };
+  extra = self: {
+    swift_sources = swift_sources_6_2;
+  };
   f = self: {
     stdenv = clangStdenv;
+    swift_release = "6.2.4";
   };
 }
