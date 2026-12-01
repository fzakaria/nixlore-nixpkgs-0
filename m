From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustPlatform.rustLibVendorSrc: init
Date: Tue, 01 Dec 2026 08:32:22 +0000
Message-ID: <596011.patch.f6739afbc63f@nixpkgs.nixlore.dev>
In-Reply-To: <596011@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011/commits/f6739afbc63f5ba974f9a00de948c76cfec430ce
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like rustVendorSrc, useful when compiling against rustLibSrc, but smaller
---
 pkgs/development/compilers/rust/make-rust-platform.nix  | 9 +++++++++
 pkgs/development/compilers/rust/rust-lib-vendor-src.nix | 6 ++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/compilers/rust/rust-lib-vendor-src.nix

diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 254ae918bbf6..96e4643682d0 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -6,6 +6,7 @@
   config,
   stdenv,
   runCommand,
+  symlinkJoin,
   generateSplicesForMkScope,
   makeScopeWithSplicing',
 }@prev:
@@ -57,6 +58,14 @@
         inherit runCommand rustc;
       };
 
+      # Useful when rebuilding std
+      # e.g. when building wasm with wasm-pack
+      # Only contains crates needed to rebuild std, much smaller than rustVendorSrc
+      rustLibVendorSrc = callPackage ./rust-lib-vendor-src.nix {
+        inherit symlinkJoin;
+        inherit (self) rustLibSrc;
+      };
+
       # Hooks
       inherit
         (callPackages ../../../build-support/rust/hooks {
diff --git a/pkgs/development/compilers/rust/rust-lib-vendor-src.nix b/pkgs/development/compilers/rust/rust-lib-vendor-src.nix
new file mode 100644
index 000000000000..a554f99aabce
--- /dev/null
+++ b/pkgs/development/compilers/rust/rust-lib-vendor-src.nix
@@ -0,0 +1,6 @@
+{ symlinkJoin, rustLibSrc }:
+
+symlinkJoin {
+  name = "rust-lib-vendor-src";
+  paths = [ (rustLibSrc + /vendor) ];
+}
