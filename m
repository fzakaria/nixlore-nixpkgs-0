From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-synapse-compress-state: fix build
Date: Fri, 06 Nov 2026 04:05:17 +0000
Message-ID: <583859.patch.d5479dc2485b@nixpkgs.nixlore.dev>
In-Reply-To: <583859@nixpkgs.nixlore.dev>
References: <583859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583859/commits/d5479dc2485ba35017271062a373172d2c709327
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to fail with

    error: failed to run custom build command for `tikv-jemalloc-sys v0.5.4+5.3.0-patched`

    Caused by:
      process didn't exit successfully: `/build/source/target/release/build/tikv-jemalloc-sys-682bbdb353d327ea/build-script-build` (exit status: 101)
      --- stdout
      TARGET=x86_64-unknown-linux-gnu
      HOST=x86_64-unknown-linux-gnu
      NUM_JOBS=8
      OUT_DIR="/build/source/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-766718f8180d0d65/out"
      BUILD_DIR="/build/source/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-766718f8180d0d65/out/build"
      SRC_DIR="/build/rust-synapse-compress-state-0.1.4-vendor/source-registry-0/tikv-jemalloc-sys-0.5.4+5.3.0-patched"
      cargo:rustc-cfg=prefixed
      cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
      jemalloc override set

      --- stderr

      thread 'main' (1465) panicked at /build/rust-synapse-compress-state-0.1.4-vendor/source-registry-0/tikv-jemalloc-sys-0.5.4+5.3.0-patched/build.rs:106:9:
      Path to `jemalloc` in `JEMALLOC_OVERRIDE=nixpkgs.D2Su/use/system/library/lib/libjemalloc` does not exist
      note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
---
 pkgs/by-name/ru/rust-synapse-compress-state/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-synapse-compress-state/package.nix b/pkgs/by-name/ru/rust-synapse-compress-state/package.nix
index 0d1fa5c5b7a4..16db85c4a15e 100644
--- a/pkgs/by-name/ru/rust-synapse-compress-state/package.nix
+++ b/pkgs/by-name/ru/rust-synapse-compress-state/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,7 +34,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    rust-jemalloc-sys
+  ];
 
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
