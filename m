From: "N4CH72HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-continuwuity: re-apply patch
Date: Sat, 10 Jan 2026 15:49:53 +0000
Message-ID: <478759.patch.e29fc9c65ad7@nixpkgs.nixlore.dev>
In-Reply-To: <478759@nixpkgs.nixlore.dev>
References: <478759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478759/commits/e29fc9c65ad7e3d8f72fe1b257d31581ea943f7d
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-continuwuity/package.nix        | 44 +++----------------
 1 file changed, 5 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index 6cfd44a79041..4f2fffe47952 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -10,20 +10,13 @@
   nix-update-script,
   testers,
   matrix-continuwuity,
-  enableBlurhashing ? true,
-  # upstream continuwuity enables jemalloc by default, so we follow suit
-  enableJemalloc ? true,
   rust-jemalloc-sys-unprefixed,
-  enableLiburing ? stdenv.hostPlatform.isLinux,
   liburing,
   nixosTests,
 }:
 let
   rocksdb' =
     (rocksdb.override {
-      inherit enableLiburing;
-      # rocksdb does not support prefixed jemalloc, which is required on darwin
-      enableJemalloc = enableJemalloc && !stdenv.hostPlatform.isDarwin;
       jemalloc = rust-jemalloc-sys-unprefixed;
     }).overrideAttrs
       (
@@ -77,17 +70,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g2KidOlYvJgGsiX2qq9pmJjLmzVgbJHv8VaulYIiKKo=";
+    hash = "sha256-3c82xu264E5mmwcG6iJ4VinEm/b0h+DaJRHw4i4ami4=";
   };
 
-  cargoHash = "sha256-nOawYriRWw6O890J6V/InKlijCO6CqwvIuOOTjorJns=";
+  cargoHash = "sha256-ShLXOvWRwNYYf7gWYV24DnsNeIaa4mMZ77UJ56d0gIo=";
 
   nativeBuildInputs = [
     pkg-config
@@ -97,11 +90,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bzip2
     zstd
-  ]
-  ++ lib.optional enableJemalloc [
     rust-jemalloc-sys-unprefixed
-  ]
-  ++ lib.optional enableLiburing liburing;
+    liburing
+  ];
 
   env = {
     ZSTD_SYS_USE_PKG_CONFIG = true;
@@ -109,31 +100,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ROCKSDB_LIB_DIR = "${rocksdb'}/lib";
   };
 
-  buildNoDefaultFeatures = true;
-  # See https://forgejo.ellis.link/continuwuation/continuwuity/src/branch/main/Cargo.toml
-  # for available features.
-  # We enable all default features except jemalloc, blurhashing, and io_uring, which
-  # we guard behind our own (default-enabled) flags.
-  buildFeatures = [
-    "brotli_compression"
-    "direct_tls"
-    "element_hacks"
-    "gzip_compression"
-    "media_thumbnail"
-    "release_max_log_level"
-    "systemd"
-    "url_preview"
-    "zstd_compression"
-    "bindgen-runtime"
-    "ldap"
-  ]
-  ++ lib.optional enableBlurhashing "blurhashing"
-  ++ lib.optional enableJemalloc [
-    "jemalloc"
-    "jemalloc_conf"
-  ]
-  ++ lib.optional enableLiburing "io_uring";
-
   passthru = {
     rocksdb = rocksdb'; # make used rocksdb version available (e.g., for backup scripts)
     updateScript = nix-update-script { };
