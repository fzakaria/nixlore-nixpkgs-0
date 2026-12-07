From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! vector: allow customizing Cargo features
Date: Mon, 07 Dec 2026 06:24:26 +0000
Message-ID: <598625.patch.784a398b5fe9@nixpkgs.nixlore.dev>
In-Reply-To: <598625@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625/commits/784a398b5fe96478154c04998c116ff5b0458af8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 32 ++++++++++--------------------
 1 file changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index ed37402c26fc..c989eb6c674a 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -29,12 +29,6 @@
   features ? [ ],
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux isDarwin;
-  withKafka =
-    withDefaultFeatures || lib.elem "sinks-kafka" features || lib.elem "sources-kafka" features;
-  withJemalloc = withDefaultFeatures || lib.elem "tikv-jemallocator" features;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
   version = "0.63.0";
@@ -72,30 +66,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ]
   # Provides the mig command used by the build scripts
-  ++ lib.optional isDarwin darwin.bootstrap_cmds;
-
+  ++ lib.optional stdenv.hostPlatform.isDarwin darwin.bootstrap_cmds;
   buildInputs = [
+    cyrus_sasl
     oniguruma
     openssl
     protobuf
-    zstd
-  ]
-  ++ lib.optionals withKafka [
-    cyrus_sasl
     rdkafka
+    zstd
   ]
-  ++ lib.optional (withJemalloc && isLinux) rust-jemalloc-sys-unprefixed
-  ++ lib.optional (withJemalloc && isDarwin) rust-jemalloc-sys
-  ++ lib.optionals isDarwin [
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ rust-jemalloc-sys-unprefixed ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rust-jemalloc-sys
     libiconv
     coreutils
     zlib
   ];
 
   buildNoDefaultFeatures = !withDefaultFeatures;
-  buildFeatures = lib.unique (
-    features ++ lib.optional (!withDefaultFeatures && withJemalloc) "tikv-jemallocator"
-  );
+  buildFeatures = features;
 
   env = {
     # Fix build with gcc 15
@@ -114,12 +103,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     TZDIR = "${tzdata}/share/zoneinfo";
 
-    CARGO_PROFILE_RELEASE_LTO = "fat";
-    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
-  }
-  // lib.optionalAttrs withKafka {
     # needed to dynamically link rdkafka
     CARGO_FEATURE_DYNAMIC_LINKING = 1;
+
+    CARGO_PROFILE_RELEASE_LTO = "fat";
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
   };
 
   # upstream does not keep up to date with rust. let's not fail on every warning
