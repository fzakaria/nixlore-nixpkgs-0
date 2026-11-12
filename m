From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys-unprefixed`
Date: Thu, 12 Nov 2026 21:05:14 +0000
Message-ID: <587371.patch.d0226b54ed65@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371/commits/d0226b54ed65ac661adac022d998bb608d61a936
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* use sys libs instead of vendored versions to fix build, similar to
  the fix for `stalwart_0_15` (#586026)

Related: #537108
Related: #584347
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index ca0ea17ac919..29d2ef43e187 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -2,11 +2,13 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   pkg-config,
   protobuf,
   bzip2,
   openssl,
   sqlite,
+  rust-jemalloc-sys-unprefixed,
   foundationdb,
   zstd,
   stdenv,
@@ -64,10 +66,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-imB0ItaQdHCJ5beJ0NOkl/8LdTF1Ocf6YPqSbjsn+Ps=";
 
   env = {
-    # https://docs.rs/openssl/latest/openssl/#manual
-    OPENSSL_NO_VENDOR = true;
-    OPENSSL_DIR = lib.getDev openssl;
-    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
     ZSTD_SYS_USE_PKG_CONFIG = true;
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
@@ -77,7 +75,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
       {
         # Required to fix Stalwart on ARM systems with 16 KB page size.
-        # Using rust-jemalloc-sys causes segmentation faults on x86_64.
         JEMALLOC_SYS_WITH_LG_PAGE = 16;
       };
 
@@ -87,13 +84,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    pkg-config
     protobuf
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
+    aws-lc
     bzip2
     openssl
+    rust-jemalloc-sys-unprefixed
     sqlite
     zstd
   ]
@@ -110,6 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "redis"
     "azure"
     "nats"
+    "tikv-jemallocator/unprefixed_malloc_on_supported_platforms"
   ]
   ++ lib.optionals withFoundationdb [ "foundationdb" ]
   ++ lib.optionals stalwartEnterprise [ "enterprise" ];
