From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] swiftPackages_ng: init package set
Date: Sun, 30 Aug 2026 03:42:24 +0000
Message-ID: <557896.patch.f26a0bb1ebc7@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f26a0bb1ebc7c23cfb3b576ea4ebf43455da1861
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Establish a parallel package set while the new Swift packaging is set
up. The primary purpose is to allow packages to be added incrementally
while still allowing `git bisect` to work. Otherwise, `swift` would be
broken until this series was done (or it would have to be a single,
large commit). This approach seems like the least bad one.
---
 pkgs/top-level/all-packages.nix   |  1 +
 pkgs/top-level/swift-packages.nix | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/top-level/swift-packages.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac01df0d1580..62735cba83b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4103,6 +4103,7 @@ with pkgs;
   };
 
   swiftPackages = recurseIntoAttrs (callPackage ../development/compilers/swift { });
+  swiftPackages_ng = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages)
     swift
     swiftpm
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
new file mode 100644
index 000000000000..42f30babff2d
--- /dev/null
+++ b/pkgs/top-level/swift-packages.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  clangStdenv,
+  generateSplicesForMkScope,
+  makeScopeWithSplicing',
+  otherSplices ? generateSplicesForMkScope "swiftPackages_ng",
+}:
+
+makeScopeWithSplicing' {
+  inherit otherSplices;
+  extra = self: { };
+  f = self: {
+    stdenv = clangStdenv;
+  };
+}
