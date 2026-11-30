From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: add patch to fix CVE-2026-115905
Date: Mon, 30 Nov 2026 13:40:58 +0000
Message-ID: <595566.patch.12bf07fa0519@nixpkgs.nixlore.dev>
In-Reply-To: <595566@nixpkgs.nixlore.dev>
References: <595566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595566/commits/12bf07fa051972c2407f4237462913299266087a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gleam package depended on the vulnerable zip crate of version 8.6.0.
This patch updates the crate to at least version 9.1 to fix several CVEs.

The zip crate prior to version 9.0.5 is affected by the following CVEs:
  * CVE-2026-115905
  * CVE-2026-115906
  * CVE-2026-115907
  * CVE-2026-115908
  * CVE-2026-115909

Versions prior to 9.1.0 are affected by the following relevant GitHub
security advisories:
  * GHSA-wjr6-mhvj-cjvm
  * GHSA-gmfj-vffv-32pw

(cherry picked from commit eab6a057c1efca9f16f8d157bc96d85f7c313630)
---
 .../fix-for-CVE-2026-115905-cargoDeps.patch   | 152 ++++++++++++++++++
 .../gl/gleam/fix-for-CVE-2026-115905.patch    |  44 +++++
 pkgs/by-name/gl/gleam/package.nix             |   9 +-
 3 files changed, 204 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch
 create mode 100644 pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch

diff --git a/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch b/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch
new file mode 100644
index 000000000000..8c2cece5a399
--- /dev/null
+++ b/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905-cargoDeps.patch
@@ -0,0 +1,152 @@
+From d910d560242581cb47742ec6928e04f2a18a9fb6 Mon Sep 17 00:00:00 2001
+From: Jan Fooken <dev@janvhs.com>
+Date: Sat, 28 Nov 2026 13:37:49 +0100
+Subject: [PATCH] Update Cargo.lock file due to several security issues in the
+ zip crate
+
+The zip crate prior to version 9.0.5 is affected by the following CVEs:
+  * CVE-2026-115905
+  * CVE-2026-115906
+  * CVE-2026-115907
+  * CVE-2026-115908
+  * CVE-2026-115909
+
+Versions prior to 9.1.0 are affected by the following relevant GitHub
+security advisories:
+  * GHSA-wjr6-mhvj-cjvm
+  * GHSA-gmfj-vffv-32pw
+---
+ Cargo.lock | 39 +++++++++++++++++++++++++++------------
+ 1 file changed, 27 insertions(+), 12 deletions(-)
+
+diff --git a/Cargo.lock b/Cargo.lock
+index 6c172ab68..8b6f90eb6 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -738,6 +738,15 @@ version = "0.10.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "a6ef517f0926dd24a1582492c791b6a4818a4d94e789a334894aa15b0d12f55c"
+ 
++[[package]]
++name = "constant_time_eq"
++version = "0.6.2"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "144e7f1de087984240b7816d47f698b414979faa6f40839c5b86d6bd47db57b7"
++dependencies = [
++ "rustversion",
++]
++
+ [[package]]
+ name = "cookie-factory"
+ version = "0.3.3"
+@@ -1536,7 +1545,7 @@ dependencies = [
+  "ignore",
+  "imbl",
+  "insta",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "lsp-server",
+  "opener",
+  "pretty_assertions",
+@@ -1548,7 +1557,7 @@ dependencies = [
+  "same-file",
+  "serde",
+  "serde_json",
+- "sha2 0.10.9",
++ "sha2 0.11.0",
+  "strum",
+  "tar",
+  "tempfile",
+@@ -1591,7 +1600,7 @@ dependencies = [
+  "imbl",
+  "indexmap",
+  "insta",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "lsp-server",
+  "num-bigint 0.5.1",
+  "num-traits",
+@@ -1630,7 +1639,7 @@ dependencies = [
+  "camino",
+  "ecow",
+  "gleam-core",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "pretty-arena",
+  "pretty_assertions",
+  "src-span",
+@@ -1650,7 +1659,7 @@ dependencies = [
+  "hexpm",
+  "imbl",
+  "insta",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "lsp-server",
+  "num-bigint 0.5.1",
+  "serde",
+@@ -1673,7 +1682,7 @@ dependencies = [
+  "gleam-format",
+  "hexpm",
+  "imbl",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "serde",
+  "serde-wasm-bindgen",
+  "termcolor",
+@@ -4091,7 +4100,7 @@ dependencies = [
+  "gleam-core",
+  "imbl",
+  "insta",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "regex",
+  "test-helpers-rs",
+  "toml 1.1.4+spec-1.1.0",
+@@ -4105,7 +4114,7 @@ dependencies = [
+  "gleam-core",
+  "imbl",
+  "insta",
+- "itertools 0.13.0",
++ "itertools 0.15.0",
+  "regex",
+  "test-helpers-rs",
+  "toml 1.1.4+spec-1.1.0",
+@@ -4457,9 +4466,9 @@ checksum = "6af6ae20167a9ece4bcb41af5b80f8a1f1df981f6391189ce00fd257af04126a"
+ 
+ [[package]]
+ name = "typed-path"
+-version = "0.12.3"
++version = "0.13.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "8e28f89b80c87b8fb0cf04ab448d5dd0dd0ade2f8891bae878de66a75a28600e"
++checksum = "9ce898823d8cd0f028662d2f349694b1af0a5cc9be83f1d213a00d3147445e1e"
+ 
+ [[package]]
+ name = "typenum"
+@@ -5098,15 +5107,21 @@ dependencies = [
+ 
+ [[package]]
+ name = "zip"
+-version = "8.6.0"
++version = "9.9.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2d04a6b5381502aa6087c94c669499eb1602eb9c5e8198e534de571f7154809b"
++checksum = "07db37dec4a7c468df4723fba4cadb4822d1d0f10dbea367100b6a6881b2a9c9"
+ dependencies = [
++ "constant_time_eq",
+  "crc32fast",
+  "flate2",
++ "getrandom 0.4.3",
+  "indexmap",
++ "libc",
+  "memchr",
++ "nix",
+  "typed-path",
++ "windows-sys 0.61.2",
++ "zeroize",
+  "zopfli",
+ ]
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch b/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch
new file mode 100644
index 000000000000..e0550fb1a1b1
--- /dev/null
+++ b/pkgs/by-name/gl/gleam/fix-for-CVE-2026-115905.patch
@@ -0,0 +1,44 @@
+From: Jan Fooken <jan.fooken@suse.com>
+Date: 2026-10-27 14:21:33 +0000
+Subject: Update zip crate due to several security issues
+References: bsc#1287931 GHSA-wjr6-mhvj-cjvm GHSA-gmfj-vffv-32pw
+Upstream: never
+
+The zip crate prior to version 9.0.5 is affected by the following CVEs:
+  * CVE-2026-115905
+  * CVE-2026-115906
+  * CVE-2026-115907
+  * CVE-2026-115908
+  * CVE-2026-115909
+
+Versions prior to 9.1.0 are affected by the following relevant GitHub
+security advisories:
+  * GHSA-wjr6-mhvj-cjvm
+  * GHSA-gmfj-vffv-32pw
+
+Index: gleam-1.17.0/compiler-cli/Cargo.toml
+===================================================================
+--- gleam-1.17.0.orig/compiler-cli/Cargo.toml
++++ gleam-1.17.0/compiler-cli/Cargo.toml
+@@ -34,7 +34,7 @@ fslock = "0"
+ # Provides a way to determine if two files are the same using filesystem node ids
+ same-file = "1"
+ # Creation of zip files
+-zip = { version = "8", features = ["deflate"], default-features = false }
++zip = { version = "9.1.0", features = ["deflate"], default-features = false }
+ 
+ async-trait.workspace = true
+ base16.workspace = true
+Index: gleam-1.17.0/compiler-cli/src/fs.rs
+===================================================================
+--- gleam-1.17.0.orig/compiler-cli/src/fs.rs
++++ gleam-1.17.0/compiler-cli/src/fs.rs
+@@ -866,7 +866,7 @@ impl<W: Write + io::Seek> ZipArchive<W>
+         Ok(())
+     }
+ 
+-    fn options(&self) -> zip::write::FileOptions<'static, ()> {
++    fn options(&self) -> zip::write::FileOptions<'static, 'static, ()> {
+         zip::write::SimpleFileOptions::default()
+     }
+ }
diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 43bc591a2a1d..7aaf0e2fed63 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -26,7 +26,14 @@ rustPackages_1_98.rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-L7M1/nGDiB4D+yX1cjQ7mqNQ7YuC1BctLXEvnNjPz7A=";
   };
 
-  cargoHash = "sha256-ZyxYe7O+XDcSuWGBACv3F8FNmdCfHwVUrwx34E1a5es=";
+  cargoPatches = [
+    # Upgrade the zip crate to at least version 9.1 due to several CVEs
+    ./fix-for-CVE-2026-115905.patch
+    # Upgrade the Cargo lock file, because of the Nix offline builds
+    ./fix-for-CVE-2026-115905-cargoDeps.patch
+  ];
+
+  cargoHash = "sha256-BPp86e7TAEZb8iEFmqewqDna3Xf3tcZooO9iTfQA9q0=";
 
   nativeBuildInputs = [
     pkg-config
