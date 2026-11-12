From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: 2606-2 -> 2609-2
Date: Thu, 12 Nov 2026 09:24:26 +0000
Message-ID: <587082.patch.44f159be86b1@nixpkgs.nixlore.dev>
In-Reply-To: <587082@nixpkgs.nixlore.dev>
References: <587082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587082/commits/44f159be86b1c283d53c3d88f16aa82752d0d6ba
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkadot/package.nix          | 13 ++++---------
 pkgs/by-name/po/polkadot/picosimd-0.9.3.patch | 16 ----------------
 2 files changed, 4 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/po/polkadot/picosimd-0.9.3.patch

diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index 86640213004d..4daa5d37edd5 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -4,7 +4,6 @@
   lib,
   nix-update-script,
   openssl,
-  zstd,
   pkg-config,
   protobuf,
   rocksdb,
@@ -12,17 +11,18 @@
   rustPlatform,
   rustc,
   stdenv,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkadot";
-  version = "2606-2";
+  version = "2609-2";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "polkadot-sdk";
     rev = "polkadot-stable${finalAttrs.version}";
-    hash = "sha256-Pwu+l4DaS/37yegNedNm3yZHBPng8ECdECdDq/XkWjs=";
+    hash = "sha256-kXMJWznzWwneC7h23i3WdFzLRHSP8rwyE5Iox4G3MPk=";
 
     # the build process of polkadot requires a .git folder in order to determine
     # the git commit hash that is being built and add it to the version string.
@@ -43,12 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm .git_commit
   '';
 
-  cargoPatches = [
-    # make picosimd compile on nix (https://github.com/koute/picosimd/pull/3)
-    ./picosimd-0.9.3.patch
-  ];
-
-  cargoHash = "sha256-2YXF6bcsSuhtdPASAb3KKQ7+y1nFeUVziDug6/PJOSk=";
+  cargoHash = "sha256-Ia4AN9XamXvBEN3q7LZASoPAD7dhnhgz2Sl8Swmmmo8=";
 
   buildType = "production";
   buildAndTestSubdir = "polkadot";
diff --git a/pkgs/by-name/po/polkadot/picosimd-0.9.3.patch b/pkgs/by-name/po/polkadot/picosimd-0.9.3.patch
deleted file mode 100644
index f2aca0adcf8f..000000000000
--- a/pkgs/by-name/po/polkadot/picosimd-0.9.3.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 966130af88..00710f9652 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -15086,9 +15086,9 @@ dependencies = [
- 
- [[package]]
- name = "picosimd"
--version = "0.9.2"
-+version = "0.9.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "af35c838647fef3d6d052e27006ef88ea162336eee33063c50a63f163c18cdeb"
-+checksum = "3f8cf1ae70818c6476eb2da0ac8f3f55ecdea41a7aa16824ea6efc4a31cccf41"
- 
- [[package]]
- name = "pin-project"
