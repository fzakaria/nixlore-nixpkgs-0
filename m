From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scx.rustscheds: link only std's rust-src crates, remap rustc paths
Date: Tue, 01 Dec 2026 08:32:23 +0000
Message-ID: <596011.patch.9dab87115474@nixpkgs.nixlore.dev>
In-Reply-To: <596011@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011/commits/9dab8711547404a249c809297f7ce9f6d1d6b20f
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-Zbuild-std only needs the 30 crates vendored under rust-src's library
(19 MiB). Previously the whole rust vendor tree (1900 crates, 2.4 GiB)
was copied into the cargo registry; symlink the library vendored crates
that cargo didn't already provide instead.

Also remap the sysroot and rust-src store paths to /rustc via
NIX_RUSTFLAGS, so they aren't embedded in the output and the
removeReferencesTo postFixup becomes unnecessary.

Assisted-by: omp: DeepSeek V4.1 Flash 1017
---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 32f3d86bfb70..676223c5899c 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -15,14 +15,13 @@
   nix-update-script,
   nixosTests,
   openssl,
-  removeReferencesTo,
 }:
 let
   rustPackages = rust.packages.stable;
   inherit (rustPackages.rustc) llvmPackages;
   inherit (rustPackages.rustPlatform) rustLibSrc;
   sysroot = symlinkJoin {
-    name = "rustc-sysroot-with-libsrc";
+    name = "rustc-sysroot-with-lib-src";
     paths = [ rustPackages.rustc-unwrapped ];
     postBuild = ''
       mkdir -p $out/lib/rustlib/src/rust
@@ -66,7 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
     bpf-linker
     llvmPackages.bintools-unwrapped
-    removeReferencesTo
   ];
 
   buildInputs = [
@@ -80,6 +78,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # fatal error: 'errno.h' file not found
     BPF_EXTRA_CFLAGS_PRE_INCL = "-idirafter ${lib.getInclude stdenv.cc.libc}/include";
     EXPECTED_SCHEDULERS = lib.concatStringsSep " " finalAttrs.passthru.schedulers;
+    NIX_RUSTFLAGS = lib.concatStringsSep " " [
+      "--remap-path-prefix=${sysroot}=/rustc"
+      "--remap-path-prefix=${rustLibSrc}=/rustc/lib/rustlib/src/rust/library"
+    ];
   };
 
   # most of the tests rely on system CPU topology info,
@@ -88,7 +90,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # required for rebuilding std for rust eBPF schedulers
   postPatch = ''
-    cp -a ${rustPlatform.rustVendorSrc}/. "$cargoDepsCopy/source-registry-0/"
+    for crate in ${rustPlatform.rustLibVendorSrc}/*; do
+      name=$(basename "$crate")
+      [ -e "$cargoDepsCopy/source-registry-0/$name" ] ||
+        ln -s "$crate" "$cargoDepsCopy/source-registry-0/$name"
+    done
   '';
 
   postInstall = ''
@@ -125,12 +131,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  postFixup = ''
-    for file in $out/bin/*; do
-      remove-references-to -t ${rustLibSrc} -t ${sysroot} $file
-    done
-  '';
-
   passthru.tests.basic = nixosTests.scx-loader;
   passthru.updateScript = nix-update-script { };
   passthru.schedulers = [
