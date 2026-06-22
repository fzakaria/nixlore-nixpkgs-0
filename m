From: "Benoit de Chezelles" <benoit.dechezelles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrefly: 1.0.0 -> 1.1.1
Date: Mon, 22 Jun 2026 03:13:43 +0000
Message-ID: <534110.patch.0c8249f7ecc3@nixpkgs.nixlore.dev>
In-Reply-To: <534110@nixpkgs.nixlore.dev>
References: <534110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534110/commits/0c8249f7ecc32ff91c3b9dbfd2240de24b07c1b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60d19609848bac2c150701d1c5e4eab99ea4c005)
---
 pkgs/by-name/py/pyrefly/fix-cargo-lock.patch | 12 ------------
 pkgs/by-name/py/pyrefly/package.nix          | 13 +++----------
 2 files changed, 3 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/py/pyrefly/fix-cargo-lock.patch

diff --git a/pkgs/by-name/py/pyrefly/fix-cargo-lock.patch b/pkgs/by-name/py/pyrefly/fix-cargo-lock.patch
deleted file mode 100644
index 4f02e23011f3..000000000000
--- a/pkgs/by-name/py/pyrefly/fix-cargo-lock.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index c8c39e9617888199b86fa7c0273c0edebc85df2f..ea5e7b7e633a2de582a7b013a32a6eb6b166e2db 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -2866,6 +2866,7 @@ dependencies = [
- name = "rustversion"
- version = "1.0.22"
- source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
- 
- [[package]]
- name = "ryu"
diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 3997c0ec9577..a6466acfa2a1 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -10,22 +10,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pyrefly";
-  version = "1.0.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "pyrefly";
     tag = finalAttrs.version;
-    hash = "sha256-S3phcTwZlG9VBHdYzcbsLzj0uqBUDy4Xfy/tlp3AQZg=";
+    hash = "sha256-GHH+oG3oUEmGNEmtrmra321UIgRD04Eq1Ct0H7VsjxU=";
   };
 
   buildAndTestSubdir = "pyrefly";
 
-  cargoPatches = [
-    # https://github.com/facebook/pyrefly/issues/3383
-    ./fix-cargo-lock.patch
-  ];
-  cargoHash = "sha256-OfbPPANsAhrp2MbzDEHGRLWWmUkbMMGKR5B4R6lXdE4=";
+  cargoHash = "sha256-vOHcmYVKlsxueWjvCCDWwSfJt+2/71b5+NdQyW3jYH4=";
 
   buildInputs = [ rust-jemalloc-sys ];
 
@@ -42,9 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export TMPDIR=$(mktemp -d)
   '';
 
-  # requires unstable rust features
-  env.RUSTC_BOOTSTRAP = 1;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
