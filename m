From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: update webpki
Date: Thu, 22 Oct 2026 05:16:14 +0000
Message-ID: <577188.patch.1fa5d0ed2d8a@nixpkgs.nixlore.dev>
In-Reply-To: <577188@nixpkgs.nixlore.dev>
References: <577188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577188/commits/1fa5d0ed2d8abec816654f8a91e9321fdbbb30f3
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64d96362a8893ab371e184366e20f16e53a434b5)
---
 pkgs/by-name/cl/clash-verge-rev/package.nix   | 10 ++-
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix |  8 ++-
 .../cl/clash-verge-rev/update-webpki.patch    | 69 +++++++++++++++++++
 3 files changed, 85 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/clash-verge-rev/update-webpki.patch

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 072bc8b5a4bb..84661e5b7f2a 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -22,8 +22,15 @@ let
     hash = "sha256-Jw9GXD0RFFPkqhJuNZaooxIHVDt1ti0a4g863jIwtkY=";
   };
 
+  cargoPatches = [
+    # TODO: remove once upstream updates webpki
+    #  rustls-webpki 0.103.15 -> 0.103.16
+    #  webpki-root 1.0.9 -> 1.0.10
+    ./update-webpki.patch
+  ];
+
   pnpm-hash = "sha256-YoBmnZyDw245D4xI3emfScE4tbaaG5GYi+DYPM8kXfQ=";
-  vendor-hash = "sha256-EHsGCrphP6SRQ04Q0sIh8CmzMwbvqDQeiL44ItBGIaM=";
+  vendor-hash = "sha256-ANS0FA/RYtBY1tBivQOTENFH6uSwX6lKKLWr89Fo1nE=";
 
   service = callPackage ./service.nix {
     inherit
@@ -36,6 +43,7 @@ let
       pname
       version
       src
+      cargoPatches
       pnpm-hash
       vendor-hash
       meta
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 93934ddf50ee..0159c096c87c 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -2,6 +2,7 @@
   pname,
   version,
   src,
+  cargoPatches,
   meta,
 
   pnpm-hash,
@@ -26,7 +27,12 @@
   webkitgtk_4_1,
 }:
 rustPlatform.buildRustPackage {
-  inherit version src meta;
+  inherit
+    version
+    src
+    meta
+    cargoPatches
+    ;
   pname = "${pname}-unwrapped";
 
   cargoHash = vendor-hash;
diff --git a/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch b/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
new file mode 100644
index 000000000000..2b93ae8fbda4
--- /dev/null
+++ b/pkgs/by-name/cl/clash-verge-rev/update-webpki.patch
@@ -0,0 +1,69 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index d066902..4fd93cc 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -463,9 +463,9 @@ checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
+ 
+ [[package]]
+ name = "aws-lc-rs"
+-version = "1.16.1"
++version = "1.18.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "94bffc006df10ac2a68c83692d734a465f8ee6c5b384d8545a636f81d858f4bf"
++checksum = "faac5829c2b74c28f830747e7818ccfb684261b5f48a1118b1e2a13d36dfab13"
+ dependencies = [
+  "aws-lc-sys",
+  "zeroize",
+@@ -473,14 +473,15 @@ dependencies = [
+ 
+ [[package]]
+ name = "aws-lc-sys"
+-version = "0.38.0"
++version = "0.46.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "4321e568ed89bb5a7d291a7f37997c2c0df89809d7b6d12062c81ddb54aa782e"
++checksum = "f1622d8446a2d4b2ce0c7eefc73dd43a99779028d5ee5c2dd8073a658ba8a2bc"
+ dependencies = [
+  "cc",
+  "cmake",
+  "dunce",
+  "fs_extra",
++ "pkg-config",
+ ]
+ 
+ [[package]]
+@@ -6378,9 +6379,9 @@ checksum = "f87165f0995f63a9fbeea62b64d10b4d9d8e78ec6d7d51fb2125fda7bb36788f"
+ 
+ [[package]]
+ name = "rustls-webpki"
+-version = "0.103.9"
++version = "0.103.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d7df23109aa6c1567d1c575b9952556388da57401e4ace1d15f79eedad0d8f53"
++checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
+ dependencies = [
+  "aws-lc-rs",
+  "ring",
+@@ -9280,18 +9281,18 @@ dependencies = [
+ 
+ [[package]]
+ name = "webpki-root-certs"
+-version = "1.0.6"
++version = "1.0.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "804f18a4ac2676ffb4e8b5b5fa9ae38af06df08162314f96a68d2a363e21a8ca"
++checksum = "58ec80e73fd8baf57bf0d9615554c75348bda990d6d5bbeab964dd068319fecb"
+ dependencies = [
+  "rustls-pki-types",
+ ]
+ 
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.6"
++version = "1.0.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "22cfaf3c063993ff62e73cb4311efde4db1efb31ab78a3e5c457939ad5cc0bed"
++checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
+ dependencies = [
+  "rustls-pki-types",
+ ]
