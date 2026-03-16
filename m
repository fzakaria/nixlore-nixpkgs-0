From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dorion: 6.12.0 -> 6.12.1
Date: Mon, 16 Mar 2026 08:41:40 +0000
Message-ID: <500340.patch.d393a4d19fc6@nixpkgs.nixlore.dev>
In-Reply-To: <500340@nixpkgs.nixlore.dev>
References: <500340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500340/commits/d393a4d19fc6f254e6abe9b9f2eb2bb65da9be80
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dorion/no-cargo-patch.patch | 31 ---------------------
 pkgs/by-name/do/dorion/package.nix          | 18 +++---------
 2 files changed, 4 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/do/dorion/no-cargo-patch.patch

diff --git a/pkgs/by-name/do/dorion/no-cargo-patch.patch b/pkgs/by-name/do/dorion/no-cargo-patch.patch
deleted file mode 100644
index 1906d417b517..000000000000
--- a/pkgs/by-name/do/dorion/no-cargo-patch.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/src-tauri/Cargo.lock b/src-tauri/Cargo.lock
-index 13a6b54..f6bd9d6 100644
---- a/src-tauri/Cargo.lock
-+++ b/src-tauri/Cargo.lock
-@@ -5049,6 +5049,8 @@ dependencies = [
- [[package]]
- name = "tauri-plugin-shell"
- version = "2.2.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "69d5eb3368b959937ad2aeaf6ef9a8f5d11e01ffe03629d3530707bbcb27ff5d"
- dependencies = [
-  "encoding_rs",
-  "log",
-diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
-index 4dcaa86..daef086 100644
---- a/src-tauri/Cargo.toml
-+++ b/src-tauri/Cargo.toml
-@@ -12,13 +12,6 @@ rust-version = "1.84.1"
- strip = "debuginfo"
- lto = false
- 
--# Patches
--[package.metadata.patch]
--crates = ["tauri-plugin-shell"]
--
--[patch.crates-io]
--tauri-plugin-shell = { path="./target/patch/tauri-plugin-shell-2.2.1" }
--
- [build-dependencies]
- tauri-build = { version = "2.0.0", features = [] }
- 
diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
index a33fec162af6..46de25ddbec1 100644
--- a/pkgs/by-name/do/dorion/package.nix
+++ b/pkgs/by-name/do/dorion/package.nix
@@ -20,7 +20,6 @@
   webkitgtk_4_1,
   cargo-tauri,
   desktop-file-utils,
-  fetchpatch,
   pipewire,
 }:
 
@@ -42,38 +41,29 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dorion";
-  version = "6.12.0";
+  version = "6.12.1";
 
   src = fetchFromGitHub {
     owner = "SpikeHD";
     repo = "Dorion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pykmoSiV3iSaD/V/Sd5GSV/BZWhk9XVg8io1j8wZv5k=";
+    hash = "sha256-0ROpZVD+p/dz5SXwqOJKWdeG1dJd04M5u13LV1JYHlQ=";
   };
 
-  patches = [
-    # https://github.com/SpikeHD/Dorion/issues/419
-    (fetchpatch {
-      url = "https://github.com/SpikeHD/Dorion/commit/98d50dadd1a7fb018698a3fe61ac104cbe89b5d4.patch";
-      hash = "sha256-1VbB2CVMUWw18lWC4EL83VS4SdC03AxDUKRq/hQNAAg=";
-    })
-  ];
-
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-FJ4gQKgZkYqvjcqcRapJ8IQWP52kIg4uOTxifKG8zyo=";
+  cargoHash = "sha256-PSL3LfiCiYey6cizWpogQxWOtMNByPZxHkziyQG8x0w=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
       version
       src
-      patches
       ;
     pnpm = pnpm_9;
     fetcherVersion = 3;
-    hash = "sha256-qSmIyLv8A+JDbTVG+Qcvq3gqBXBGtfbH4/tN+CvEmd8=";
+    hash = "sha256-E45X3JEns1TE+SVbtbBEl+RzwRgTiGN7/N4OgJ5o63o=";
   };
 
   # CMake (webkit extension)
