From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: allow customizing Cargo features
Date: Mon, 07 Dec 2026 06:24:25 +0000
Message-ID: <598625.patch.2d771633a7cf@nixpkgs.nixlore.dev>
In-Reply-To: <598625@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625/commits/2d771633a7cf599ba9811fa12c89ec3b601eaa4d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 39 +++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 646adc50cae7..50882fb7de7b 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -24,8 +24,20 @@
   darwin,
   versionCheckHook,
   zlib,
+
+  withDefaultFeatures ? true,
+  withKafka ? withDefaultFeatures,
+  withJemalloc ? withDefaultFeatures,
+  features ? [ ],
 }:
 
+assert lib.assertMsg (
+  withDefaultFeatures -> (withKafka && withJemalloc)
+) "vector: withKafka and withJemalloc cannot be disabled when withDefaultFeatures is true";
+
+let
+  inherit (stdenv.hostPlatform) isLinux isDarwin;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
   version = "0.63.0";
@@ -63,23 +75,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ]
   # Provides the mig command used by the build scripts
-  ++ lib.optional stdenv.hostPlatform.isDarwin darwin.bootstrap_cmds;
+  ++ lib.optional isDarwin darwin.bootstrap_cmds;
+
   buildInputs = [
-    cyrus_sasl
     oniguruma
     openssl
     protobuf
-    rdkafka
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ rust-jemalloc-sys-unprefixed ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    rust-jemalloc-sys
+  ++ lib.optionals withKafka [
+    cyrus_sasl
+    rdkafka
+  ]
+  ++ lib.optional (withJemalloc && isLinux) rust-jemalloc-sys-unprefixed
+  ++ lib.optional (withJemalloc && isDarwin) rust-jemalloc-sys
+  ++ lib.optionals isDarwin [
     libiconv
     coreutils
     zlib
   ];
 
+  buildNoDefaultFeatures = !withDefaultFeatures;
+  buildFeatures = lib.unique (
+    features ++ lib.optional (!withDefaultFeatures && withJemalloc) "tikv-jemallocator"
+  );
+
   env = {
     # Fix build with gcc 15
     # https://github.com/vectordotdev/vector/issues/22888
@@ -97,11 +117,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     TZDIR = "${tzdata}/share/zoneinfo";
 
-    # needed to dynamically link rdkafka
-    CARGO_FEATURE_DYNAMIC_LINKING = 1;
-
     CARGO_PROFILE_RELEASE_LTO = "fat";
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
+  }
+  // lib.optionalAttrs withKafka {
+    # needed to dynamically link rdkafka
+    CARGO_FEATURE_DYNAMIC_LINKING = 1;
   };
 
   # upstream does not keep up to date with rust. let's not fail on every warning
