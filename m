From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.blink-cmp: 1.9.1 -> 1.10.1
Date: Fri, 20 Mar 2026 15:13:09 +0000
Message-ID: <501657.patch.08942d35f10f@nixpkgs.nixlore.dev>
In-Reply-To: <501657@nixpkgs.nixlore.dev>
References: <501657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501657/commits/08942d35f10f094eed0943b8379a233ada0261f7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Saghen/blink.cmp/blob/v1.10.1/CHANGELOG.md
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../blink-cmp/0001-pin-frizbee-0.6.0.patch    | 29 -------------------
 .../non-generated/blink-cmp/default.nix       | 12 ++------
 2 files changed, 3 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/0001-pin-frizbee-0.6.0.patch

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/0001-pin-frizbee-0.6.0.patch b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/0001-pin-frizbee-0.6.0.patch
deleted file mode 100644
index cc7defc93d90..000000000000
--- a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/0001-pin-frizbee-0.6.0.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 35bb10e..71c79eb 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -144,9 +144,9 @@ checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
-
- [[package]]
- name = "frizbee"
--version = "0.7.0"
-+version = "0.6.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4d024031f1a5bc5f19917baa0b618f1067610e35ba23e9f105653fcb27e74f5c"
-+checksum = "c3365720de81dac18e889afa72f5907aa061c975548da68e2400c056ebc94aec"
- dependencies = [
-  "multiversion",
-  "rayon",
-diff --git a/Cargo.toml b/Cargo.toml
-index 392d1bb..c776c7d 100644
---- a/Cargo.toml
-+++ b/Cargo.toml
-@@ -9,7 +9,7 @@ crate-type = ["cdylib"]
-
- [dependencies]
- regex = "1.11.2"
--frizbee = "0.7.0"
-+frizbee = "0.6.0"
- mlua = { version = "0.11.3", features = ["module", "luajit"] }
- thiserror = "2.0.16"
- blake3 = "1.8.2"
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
index 245470f302e3..071e37831d9f 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
@@ -8,24 +8,18 @@
   gitMinimal,
 }:
 let
-  version = "1.9.1";
+  version = "1.10.1";
   src = fetchFromGitHub {
     owner = "Saghen";
     repo = "blink.cmp";
     tag = "v${version}";
-    hash = "sha256-GgodXdWpQoF2z1g1/WvnSpfuhskw0aMcOoyZM5l66q8=";
+    hash = "sha256-y8f+bmPkb3M6DzcUkJMxd2woDLoBYslne7aB8A0ejCk=";
   };
   blink-fuzzy-lib = rustPlatform.buildRustPackage {
     inherit version src;
     pname = "blink-fuzzy-lib";
 
-    cargoHash = "sha256-Qdt8O7IGj2HySb1jxsv3m33ZxJg96Ckw26oTEEyQjfs=";
-
-    # NOTE: The only change in frizbee 0.7.0 was nixpkgs incompatible rust semantic changes
-    # Patch just reverts https://github.com/saghen/blink.cmp/commit/cc824ec85b789a54d05241389993c6ab8c040810
-    cargoPatches = [
-      ./0001-pin-frizbee-0.6.0.patch
-    ];
+    cargoHash = "sha256-3o2n4xwNF9Fc3VlPKf3lnvmN7FVus5jQB8gcXXwz50c=";
 
     nativeBuildInputs = [ gitMinimal ];
 
