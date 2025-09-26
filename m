From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] dprint: 0.50.1 -> 0.50.2
Date: Fri, 26 Sep 2025 08:19:19 +0000
Message-ID: <446272.patch.a4419a985739@nixpkgs.nixlore.dev>
In-Reply-To: <446272@nixpkgs.nixlore.dev>
References: <446272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446272/commits/a4419a9857395619739d7b68f7188f74b10a4a8d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dprint/dprint/compare/0.50.1...0.50.2

Upstream includes db1c469ba9bebe3b50bc8d818169050d8e267421 in this version

(cherry picked from commit 3f633d61c8e601a3c2cf711c4f7f2a6d651d4c04)
---
 pkgs/by-name/dp/dprint/package.nix          |  12 +-
 pkgs/by-name/dp/dprint/upgrade-wasmer.patch | 161 --------------------
 2 files changed, 3 insertions(+), 170 deletions(-)
 delete mode 100644 pkgs/by-name/dp/dprint/upgrade-wasmer.patch

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index f4f605507ad2..4edb27ee290a 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.50.1";
+  version = "0.50.2";
 
   # Prefer repository rather than crate here
   #   - They have Cargo.lock in the repository
@@ -20,16 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-Lt6CzSzppu5ULhzYN5FTCWtWK3AA4/8jRzXgQkU4Tco=";
+    hash = "sha256-pBiMJ+S23J5W+nldW6WpqnvkODcQsEwM2IzDhe6TUlM=";
   };
 
-  cargoPatches = [
-    # Upgrade wasmer to 6.1.0-rc.3 to fix build failure with Rust ≥ 1.89.0
-    # https://github.com/dprint/dprint/pull/1021
-    ./upgrade-wasmer.patch
-  ];
-
-  cargoHash = "sha256-RUWyR1Yr9G2xBMigDa9+LQyaU5on85xkRQYTLH9JOPg=";
+  cargoHash = "sha256-doaZlr5B9XhOaEawLGgM3yWJjgJ5f6TLUiqb+Ze+v0I=";
 
   nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     installShellFiles
diff --git a/pkgs/by-name/dp/dprint/upgrade-wasmer.patch b/pkgs/by-name/dp/dprint/upgrade-wasmer.patch
deleted file mode 100644
index 6c92628aebd2..000000000000
--- a/pkgs/by-name/dp/dprint/upgrade-wasmer.patch
+++ /dev/null
@@ -1,161 +0,0 @@
-From 379cf407bfc07380dad24aefb2db40f6852f32ed Mon Sep 17 00:00:00 2001
-From: Anders Kaseorg <andersk@mit.edu>
-Date: Mon, 25 Aug 2025 18:01:57 -0700
-Subject: [PATCH] Upgrade wasmer to 6.1.0-rc.3
-
-Signed-off-by: Anders Kaseorg <andersk@mit.edu>
----
- Cargo.lock               | 41 ++++++++++++++++++++--------------------
- crates/dprint/Cargo.toml |  4 ++--
- 2 files changed, 22 insertions(+), 23 deletions(-)
-
-diff --git a/Cargo.lock b/Cargo.lock
-index 9a1bc870..bff2c81b 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -455,9 +455,9 @@ checksum = "773648b94d0e5d620f64f280777445740e61fe701025087ec8b57f45c791888b"
- 
- [[package]]
- name = "corosensei"
--version = "0.2.1"
-+version = "0.2.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ad067b451c08956709f8762dba86e049c124ea52858e3ab8d076ba2892caa437"
-+checksum = "5d1ea1c2a2f898d2a6ff149587b8a04f41ee708d248c723f01ac2f0f01edc0b3"
- dependencies = [
-  "autocfg",
-  "cfg-if",
-@@ -776,18 +776,18 @@ dependencies = [
- 
- [[package]]
- name = "derive_more"
--version = "1.0.0"
-+version = "2.0.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4a9b99b9cbbe49445b21764dc0625032a89b145a2642e67603e1c936f5458d05"
-+checksum = "093242cf7570c207c83073cf82f79706fe7b8317e98620a47d5be7c3d8497678"
- dependencies = [
-  "derive_more-impl",
- ]
- 
- [[package]]
- name = "derive_more-impl"
--version = "1.0.0"
-+version = "2.0.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "cb7330aeadfbe296029522e6c40f315320aba36fc43a5b3632f3795348f3bd22"
-+checksum = "bda628edc44c4bb645fbe0f758797143e4e07926f7ebf4e9bdfbd3d2ce621df3"
- dependencies = [
-  "proc-macro2",
-  "quote",
-@@ -3256,16 +3256,15 @@ dependencies = [
- 
- [[package]]
- name = "wasmer"
--version = "6.0.1"
-+version = "6.1.0-rc.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f25dccc6251837449135914ee1978731c2c3df9fc727088eb7e098736c0f15d1"
-+checksum = "1e588d83a5ac7eb5e6af54ac4d34183442e4dd2a7358d2a11793b17c03b7df0b"
- dependencies = [
-  "bindgen",
-  "bytes",
-  "cfg-if",
-  "cmake",
-- "derive_more 1.0.0",
-- "idna_adapter",
-+ "derive_more 2.0.1",
-  "indexmap",
-  "js-sys",
-  "more-asserts",
-@@ -3278,7 +3277,6 @@ dependencies = [
-  "target-lexicon",
-  "thiserror 1.0.61",
-  "tracing",
-- "ureq",
-  "wasm-bindgen",
-  "wasmer-compiler",
-  "wasmer-compiler-cranelift",
-@@ -3292,9 +3290,9 @@ dependencies = [
- 
- [[package]]
- name = "wasmer-compiler"
--version = "6.0.1"
-+version = "6.1.0-rc.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6f35baeb0d5b20710b5b9c59477dbf813b1ac53da33ee46cb22f8c4190e3986e"
-+checksum = "c9542eb21b9a0f7811101e26e40e360a9ac02d093e3089c8fa62dfa102478edb"
- dependencies = [
-  "backtrace",
-  "bytes",
-@@ -3323,9 +3321,9 @@ dependencies = [
- 
- [[package]]
- name = "wasmer-compiler-cranelift"
--version = "6.0.1"
-+version = "6.1.0-rc.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6d657a96003ce3f54a3cbbf681fcd782b983f9362c97cfbbe243cbf66790e004"
-+checksum = "a69f548bcccd4791b2647e0d748eb8ddd4d0856233778867c8b0db3781a82ca1"
- dependencies = [
-  "cranelift-codegen",
-  "cranelift-entity",
-@@ -3343,9 +3341,9 @@ dependencies = [
- 
- [[package]]
- name = "wasmer-derive"
--version = "6.0.1"
-+version = "6.1.0-rc.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "62b57be80a67de03c2a02d697bfd763e097546b11f0020cf9930ebaa4f8cf965"
-+checksum = "8db532c73814748214276f878b8382a8885769fdd86d0bee2792c438b0d28c62"
- dependencies = [
-  "proc-macro-error2",
-  "proc-macro2",
-@@ -3355,9 +3353,9 @@ dependencies = [
- 
- [[package]]
- name = "wasmer-types"
--version = "6.0.1"
-+version = "6.1.0-rc.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1b8424d15f5c19a8df972fc9367d75ba3b87af63b279208d50a32e9a298d944b"
-+checksum = "81b900743ecb272e8e8a760a42e069f19d158d9fd03c6ac256026407bdc91833"
- dependencies = [
-  "bytecheck 0.6.11",
-  "enum-iterator",
-@@ -3375,9 +3373,9 @@ dependencies = [
- 
- [[package]]
- name = "wasmer-vm"
--version = "6.0.1"
-+version = "6.1.0-rc.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "faabfffefc6fc350bb5b07301f05ba604a18c3d2d97c6354183f15792577056d"
-+checksum = "40956bcf167d5bed1a940649f638e2d610e5a066863b4ab6c1ab1341fef97a9a"
- dependencies = [
-  "backtrace",
-  "cc",
-@@ -3394,6 +3392,7 @@ dependencies = [
-  "memoffset",
-  "more-asserts",
-  "region",
-+ "rustversion",
-  "scopeguard",
-  "thiserror 1.0.61",
-  "wasmer-types",
-diff --git a/crates/dprint/Cargo.toml b/crates/dprint/Cargo.toml
-index 44d107d4..af733e83 100644
---- a/crates/dprint/Cargo.toml
-+++ b/crates/dprint/Cargo.toml
-@@ -58,8 +58,8 @@ webpki-roots = "=0.26.7"
- # patch version increases of rkyv may cause panics when deserializing
- # data serialized with older versions
- rkyv = "=0.8.10"
--wasmer = "=6.0.1"
--wasmer-compiler = "=6.0.1"
-+wasmer = "=6.1.0-rc.3"
-+wasmer-compiler = "=6.1.0-rc.3"
- 
- [target.'cfg(windows)'.dependencies]
- winreg = "=0.55.0"
