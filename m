From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vector: allow customizing Cargo features
Date: Mon, 07 Dec 2026 06:24:25 +0000
Message-ID: <598625.patch.c68abdf6d336@nixpkgs.nixlore.dev>
In-Reply-To: <598625@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625/commits/c68abdf6d336c02dca6ce09bf26b9af2012db1c8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 36 ++++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 646adc50cae7..ed37402c26fc 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -24,8 +24,17 @@
   darwin,
   versionCheckHook,
   zlib,
+
+  withDefaultFeatures ? true,
+  features ? [ ],
 }:
 
+let
+  inherit (stdenv.hostPlatform) isLinux isDarwin;
+  withKafka =
+    withDefaultFeatures || lib.elem "sinks-kafka" features || lib.elem "sources-kafka" features;
+  withJemalloc = withDefaultFeatures || lib.elem "tikv-jemallocator" features;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
   version = "0.63.0";
@@ -63,23 +72,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
@@ -97,11 +114,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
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
