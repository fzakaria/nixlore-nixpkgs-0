From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air-formatter: 0.7.0 -> 0.7.1
Date: Tue, 05 Aug 2025 20:18:24 +0000
Message-ID: <431253.patch.f73c7e997662@nixpkgs.nixlore.dev>
In-Reply-To: <431253@nixpkgs.nixlore.dev>
References: <431253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431253/commits/f73c7e997662f7031dde091c9a75f2cf9317d248
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/posit-dev/air/compare/0.7.0...0.7.1

Changelog: https://github.com/posit-dev/air/releases/tag/0.7.1
---
 .../by-name/ai/air-formatter/cargo-lock.patch | 84 -------------------
 pkgs/by-name/ai/air-formatter/package.nix     |  9 +-
 2 files changed, 3 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/ai/air-formatter/cargo-lock.patch

diff --git a/pkgs/by-name/ai/air-formatter/cargo-lock.patch b/pkgs/by-name/ai/air-formatter/cargo-lock.patch
deleted file mode 100644
index ed47ef1f98b9..000000000000
--- a/pkgs/by-name/ai/air-formatter/cargo-lock.patch
+++ /dev/null
@@ -1,84 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index df5a6e9..0cf72e2 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -382,7 +382,7 @@ dependencies = [
-  "anyhow",
-  "biome_rowan",
-  "rustc-hash",
-- "tower-lsp 0.20.0 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "tower-lsp",
- ]
- 
- [[package]]
-@@ -1369,7 +1369,7 @@ dependencies = [
-  "time",
-  "tokio",
-  "tokio-util",
-- "tower-lsp 0.20.0 (git+https://github.com/lionel-/tower-lsp?branch=bugfix%2Fpatches)",
-+ "tower-lsp",
-  "tracing",
-  "tracing-subscriber",
-  "tree-sitter",
-@@ -1406,7 +1406,7 @@ dependencies = [
-  "serde_json",
-  "tokio",
-  "tokio-util",
-- "tower-lsp 0.20.0 (git+https://github.com/lionel-/tower-lsp?branch=bugfix%2Fpatches)",
-+ "tower-lsp",
-  "tracing",
-  "url",
- ]
-@@ -2311,29 +2311,6 @@ version = "0.3.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "121c2a6cda46980bb0fcd1647ffaf6cd3fc79a013de288782836f6df9c48780e"
- 
--[[package]]
--name = "tower-lsp"
--version = "0.20.0"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "d4ba052b54a6627628d9b3c34c176e7eda8359b7da9acd497b9f20998d118508"
--dependencies = [
-- "async-trait",
-- "auto_impl",
-- "bytes",
-- "dashmap 5.5.3",
-- "futures",
-- "httparse",
-- "lsp-types",
-- "memchr",
-- "serde",
-- "serde_json",
-- "tokio",
-- "tokio-util",
-- "tower",
-- "tower-lsp-macros 0.9.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "tracing",
--]
--
- [[package]]
- name = "tower-lsp"
- version = "0.20.0"
-@@ -2352,21 +2329,10 @@ dependencies = [
-  "tokio",
-  "tokio-util",
-  "tower",
-- "tower-lsp-macros 0.9.0 (git+https://github.com/lionel-/tower-lsp?branch=bugfix%2Fpatches)",
-+ "tower-lsp-macros",
-  "tracing",
- ]
- 
--[[package]]
--name = "tower-lsp-macros"
--version = "0.9.0"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "84fd902d4e0b9a4b27f2f440108dc034e1758628a9b702f8ec61ad66355422fa"
--dependencies = [
-- "proc-macro2",
-- "quote",
-- "syn 2.0.90",
--]
--
- [[package]]
- name = "tower-lsp-macros"
- version = "0.9.0"
diff --git a/pkgs/by-name/ai/air-formatter/package.nix b/pkgs/by-name/ai/air-formatter/package.nix
index 616841e24d74..70f1b416c1e7 100644
--- a/pkgs/by-name/ai/air-formatter/package.nix
+++ b/pkgs/by-name/ai/air-formatter/package.nix
@@ -7,19 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "air-formatter";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "air";
     tag = finalAttrs.version;
-    hash = "sha256-jFOhTol5e3TcU217HgcCKutydTePmc5/viilgiJqpqE=";
+    hash = "sha256-FGucu5emmBtxVloun7Kh+MWKZDYdKw+75L7g3GqQ7Tw=";
   };
 
-  # Remove duplicate entries from cargo lock
-  cargoPatches = [ ./cargo-lock.patch ];
-
-  cargoHash = "sha256-3v/pgm6BjPvQToSmZ2PrUWTrgffjifB3Xmp1liWCUck=";
+  cargoHash = "sha256-+cksQnHNXGyqbu+CoGhCEmQux7zfLIt5K5rWABfppDo=";
 
   useNextest = true;
 
