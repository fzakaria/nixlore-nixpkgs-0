From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scx.rustscheds: use __CARGO_TESTS_ONLY_SRC_ROOT
Date: Tue, 01 Dec 2026 08:32:24 +0000
Message-ID: <596011.patch.d230bdc958e9@nixpkgs.nixlore.dev>
In-Reply-To: <596011@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011/commits/d230bdc958e91052552c343185b09164285cd19f
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 29 +++----------------
 1 file changed, 4 insertions(+), 25 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 676223c5899c..18df39571830 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -1,9 +1,7 @@
 {
   lib,
   stdenv,
-  rust,
-  symlinkJoin,
-  makeRustPlatform,
+  rustPlatform,
   bpf-linker,
   pkg-config,
   installShellFiles,
@@ -17,24 +15,7 @@
   openssl,
 }:
 let
-  rustPackages = rust.packages.stable;
-  inherit (rustPackages.rustc) llvmPackages;
-  inherit (rustPackages.rustPlatform) rustLibSrc;
-  sysroot = symlinkJoin {
-    name = "rustc-sysroot-with-lib-src";
-    paths = [ rustPackages.rustc-unwrapped ];
-    postBuild = ''
-      mkdir -p $out/lib/rustlib/src/rust
-      ln -s ${rustLibSrc} $out/lib/rustlib/src/rust/library
-    '';
-  };
-  rustcWithLibSrc = rustPackages.rustc.override {
-    inherit sysroot;
-  };
-  rustPlatform = makeRustPlatform {
-    rustc = rustcWithLibSrc;
-    inherit (rustPackages) cargo;
-  };
+  inherit (rustPlatform.rust.rustc) llvmPackages;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx_rustscheds";
@@ -78,10 +59,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # fatal error: 'errno.h' file not found
     BPF_EXTRA_CFLAGS_PRE_INCL = "-idirafter ${lib.getInclude stdenv.cc.libc}/include";
     EXPECTED_SCHEDULERS = lib.concatStringsSep " " finalAttrs.passthru.schedulers;
-    NIX_RUSTFLAGS = lib.concatStringsSep " " [
-      "--remap-path-prefix=${sysroot}=/rustc"
-      "--remap-path-prefix=${rustLibSrc}=/rustc/lib/rustlib/src/rust/library"
-    ];
+    __CARGO_TESTS_ONLY_SRC_ROOT = rustPlatform.rustLibSrc;
+    NIX_RUSTFLAGS = "--remap-path-prefix=${rustPlatform.rustLibSrc}=/";
   };
 
   # most of the tests rely on system CPU topology info,
