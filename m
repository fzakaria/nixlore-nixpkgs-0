From: "Tien-Ren Chen" <trchen1033@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: Fix Windows cross compilation for Rust
Date: Thu, 23 Jul 2026 17:44:36 +0000
Message-ID: <544942.patch.e834de1d90cf@nixpkgs.nixlore.dev>
In-Reply-To: <544942@nixpkgs.nixlore.dev>
References: <544942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544942/commits/e834de1d90cf3c6db8cc61181d4b3a319ebaf21e
X-GitHub-Login: trchen1033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output executable name handling in bin_build() needs to be
aware of .exe extension for windows binaries.
---
 pkgs/build-support/rust/build-rust-crate/build-crate.nix | 3 ++-
 pkgs/build-support/rust/build-rust-crate/lib.sh          | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 7cfd5f021e68..2c415188b261 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -113,6 +113,7 @@ in
   RUSTC_DRIVER="${if useClippy then "clippy-driver" else "rustc"}"
   LIB_RUSTC_OPTS="${libRustcOpts}"
   BIN_RUSTC_OPTS="${binRustcOpts}"
+  BIN_EXT="${stdenv.hostPlatform.extensions.executable}"
   LIB_EXT="${stdenv.hostPlatform.extensions.library}"
   LIB_PATH="${libPath}"
   LIB_NAME="${libName}"
@@ -250,7 +251,7 @@ in
   ''}
 
   if [[ ''${#BINS[@]} -gt 0 ]]; then
-    export BIN_RUSTC_OPTS LINK EXTRA_LINK_ARGS EXTRA_LINK_ARGS_BINS EXTRA_LIB \
+    export BIN_RUSTC_OPTS BIN_EXT LINK EXTRA_LINK_ARGS EXTRA_LINK_ARGS_BINS EXTRA_LIB \
            BUILD_OUT_DIR EXTRA_BUILD EXTRA_FEATURES EXTRA_RUSTC_FLAGS CAP_LINTS
     export -f build_bin build_bin_test echo_build_heading noisily echo_colored echo_error
     # Generate a Makefile and pipe it to make, which handles parallel execution
diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
index 23eb7640bbbf..0d10cc9d31b1 100644
--- a/pkgs/build-support/rust/build-rust-crate/lib.sh
+++ b/pkgs/build-support/rust/build-rust-crate/lib.sh
@@ -64,7 +64,7 @@ build_bin() {
     if [ -f "$out_dir/$crate_name_.wasm" ]; then
       mv "$out_dir/$crate_name_.wasm" "$out_dir/$crate_name.wasm"
     else
-      mv "$out_dir/$crate_name_" "$out_dir/$crate_name"
+      mv "$out_dir/$crate_name_$BIN_EXT" "$out_dir/$crate_name$BIN_EXT"
     fi
   fi
 }
