From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_1: update buildFeatures to match upstream
Date: Wed, 25 Nov 2026 23:37:21 +0000
Message-ID: <593342.patch.7236cb8906b2@nixpkgs.nixlore.dev>
In-Reply-To: <593342@nixpkgs.nixlore.dev>
References: <593342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593342/commits/7236cb8906b2e7eed61788438374ff72b1abedf9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_1/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index f3199caa9181..66300deb4c22 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -9,14 +9,12 @@
 
   aws-lc,
   bzip2,
-  foundationdb,
   pkg-config,
   rocksdb_11_8,
   rust-jemalloc-sys-unprefixed,
   sqlite,
   zstd,
 
-  withFoundationdb ? false,
   stalwartEnterprise ? false,
 }:
 let
@@ -66,23 +64,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rust-jemalloc-sys-unprefixed
     sqlite
     zstd
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
+  ];
 
-  # Issue: https://github.com/stalwartlabs/stalwart/issues/1104
+  # https://github.com/stalwartlabs/stalwart/blob/v1.2.0/.github/workflows/ci.yml#L360
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "sqlite"
     "postgres"
     "mysql"
     "rocks"
+    "foundationdb"
     "s3"
     "redis"
+    "keep"
     "azure"
     "nats"
-    "keep"
+    "exchange"
   ]
-  ++ lib.optionals withFoundationdb [ "foundationdb" ]
   ++ lib.optionals stalwartEnterprise [ "enterprise" ];
 
   cargoBuildFlags = [
