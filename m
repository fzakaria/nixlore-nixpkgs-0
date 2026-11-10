From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockstream-electrs: Add missing zstd dependency
Date: Tue, 10 Nov 2026 12:11:24 +0000
Message-ID: <586061.patch.6019aefcf1aa@nixpkgs.nixlore.dev>
In-Reply-To: <586061@nixpkgs.nixlore.dev>
References: <586061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586061/commits/6019aefcf1aa633c9a4e1f34559169ef2364995f
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570944
---
 pkgs/by-name/bl/blockstream-electrs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
index 1db509d16d2a..9a104d5abc63 100644
--- a/pkgs/by-name/bl/blockstream-electrs/package.nix
+++ b/pkgs/by-name/bl/blockstream-electrs/package.nix
@@ -5,6 +5,8 @@
   lib,
   rocksdb,
   rust-jemalloc-sys,
+  zstd,
+  pkg-config,
   rustPlatform,
   stdenv,
 }:
@@ -24,12 +26,14 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     # Needed for librocksdb-sys
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
     # tikv-jemalloc-sys's vendored jemalloc configure breaks under gcc 15.
     rust-jemalloc-sys
+    zstd
   ];
 
   env = {
