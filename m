From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zat: 0.5.3 -> 0.5.4
Date: Sun, 06 Dec 2026 16:10:43 +0000
Message-ID: <598359.patch.c2c0f89c1e3d@nixpkgs.nixlore.dev>
In-Reply-To: <598359@nixpkgs.nixlore.dev>
References: <598359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598359/commits/c2c0f89c1e3d72628c8aaf0fa0497ea0b4293f8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a patch, to fix build

(cherry picked from commit e0744c34295cbe2592c80521a635fe9ec3fd8ebd)
---
 pkgs/by-name/za/zat/package.nix               | 12 +++-
 .../za/zat/tree-sitter-haskell-update.patch   | 72 +++++++++++++++++++
 2 files changed, 81 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/za/zat/tree-sitter-haskell-update.patch

diff --git a/pkgs/by-name/za/zat/package.nix b/pkgs/by-name/za/zat/package.nix
index 3ba06969cc60..02481e37b6da 100644
--- a/pkgs/by-name/za/zat/package.nix
+++ b/pkgs/by-name/za/zat/package.nix
@@ -6,18 +6,24 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zat";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "bglgwyng";
     repo = "zat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B/DT8hdtOds9d/od5QInuRu5rBprxzJOfbuj3LkGCvk=";
+    hash = "sha256-HFFVsfbT5syDxKO8ECPBIHqzJxIKAvp7X7O7Cji2Sxk=";
   };
 
+  cargoPatches = [
+    # Update outdated tree-sitter-haskell dependecy
+    # TODO: Remove this patch when PR is merged/updated tree-sitter-haskell to newer version
+    ./tree-sitter-haskell-update.patch
+  ];
+
   __structuredAttrs = true;
 
-  cargoHash = "sha256-VSu68KPkoOLyva+A3+TtdTg48xZg0LNenMq+z9xoAVU=";
+  cargoHash = "sha256-4NHV+ij01lBPSOTM5bmBdk1G3+hPRJHQbfp6t3jHlNk=";
 
   meta = {
     description = "Cat files and directories with code outline for LLM coding agents";
diff --git a/pkgs/by-name/za/zat/tree-sitter-haskell-update.patch b/pkgs/by-name/za/zat/tree-sitter-haskell-update.patch
new file mode 100644
index 000000000000..f29cb8f8b69a
--- /dev/null
+++ b/pkgs/by-name/za/zat/tree-sitter-haskell-update.patch
@@ -0,0 +1,72 @@
+From 38b32082301eb7dffcedcd641c9a102512055064 Mon Sep 17 00:00:00 2001
+From: Hiroaki Tagawa <tagawa0525@gmail.com>
+Date: Thu, 1 Oct 2026 01:10:55 +0900
+Subject: [PATCH] build(deps): bump tree-sitter-haskell to 0.24.1
+
+tree-sitter-haskell 0.23.1 bundles an old tree_sitter/array.h whose
+array_push() updates `contents` through a cast to a different struct type
+and then reads it back through the original type. With gcc 16 this is
+miscompiled under strict aliasing: the write after realloc() goes to the
+freed block, and `cargo test --release` aborts in test_haskell with
+"corrupted size vs. prev_size" (valgrind: invalid write in advance(),
+scanner.c). tree-sitter-haskell 0.24.0 ships the fixed array.h.
+
+0.24 also fixes the node name typo type_synomym -> type_synonym, so update
+queries/haskell.scm accordingly.
+---
+ Cargo.lock          | 6 +++---
+ Cargo.toml          | 2 +-
+ queries/haskell.scm | 2 +-
+ 3 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index 532d76f..c680700 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -246,9 +246,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tree-sitter-haskell"
+-version = "0.23.1"
++version = "0.24.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "977c51e504548cba13fc27cb5a2edab2124cf6716a1934915d07ab99523b05a4"
++checksum = "781de30e0d1ec8e6db4ed799d36ce1cedaf4684374dada45ebe2a8ea44c3f814"
+ dependencies = [
+  "cc",
+  "tree-sitter-language",
+@@ -364,7 +364,7 @@ checksum = "cfe53a6657fd280eaa890a3bc59152892ffa3e30101319d168b781ed6529b049"
+ 
+ [[package]]
+ name = "zat"
+-version = "0.5.3"
++version = "0.5.4"
+ dependencies = [
+  "pretty_assertions",
+  "streaming-iterator",
+diff --git a/Cargo.toml b/Cargo.toml
+index e59fccb..38c3415 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -14,7 +14,7 @@ tree-sitter-javascript = "0.25.0"
+ tree-sitter-python = "0.25.0"
+ tree-sitter-rust = "0.24.1"
+ tree-sitter-typescript = "0.23.2"
+-tree-sitter-haskell = "0.23.1"
++tree-sitter-haskell = "0.24.1"
+ tree-sitter-swift = "0.7.1"
+ tree-sitter-kotlin-ng = "1.1.0"
+ tree-sitter-c-sharp = "0.23.1"
+diff --git a/queries/haskell.scm b/queries/haskell.scm
+index 6c9c6aa..98de40d 100644
+--- a/queries/haskell.scm
++++ b/queries/haskell.scm
+@@ -13,7 +13,7 @@
+ (newtype) @show
+ 
+ ; type synonym
+-(type_synomym) @show
++(type_synonym) @show
+ 
+ ; class declaration (hide method bodies, show header)
+ (class
