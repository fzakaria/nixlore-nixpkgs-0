From: "Tomas Virgl" <739690+tvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reth: fix build with system libraries
Date: Sat, 14 Nov 2026 19:53:08 +0000
Message-ID: <588321.patch.5b549c3edb84@nixpkgs.nixlore.dev>
In-Reply-To: <588321@nixpkgs.nixlore.dev>
References: <588321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588321/commits/5b549c3edb841a2589933d81176f128bbe7b4d0e
X-GitHub-Login: tvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pkg-config and the native libraries required by cargoSetupHook: libgit2, zlib, zstd and rust-jemalloc-sys.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol Fast)
---
 pkgs/by-name/re/reth/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/re/reth/package.nix b/pkgs/by-name/re/reth/package.nix
index 276769b04942..9ac86127ae94 100644
--- a/pkgs/by-name/re/reth/package.nix
+++ b/pkgs/by-name/re/reth/package.nix
@@ -1,8 +1,13 @@
 {
   lib,
   fetchFromGitHub,
+  libgit2,
   nix-update-script,
+  pkg-config,
+  rust-jemalloc-sys,
   rustPlatform,
+  zlib,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,9 +24,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-WDe75Sg7y4GfH3dSfY48aXrIBe89skj1VW0NcgtLEVU=";
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [
+    libgit2
+    rust-jemalloc-sys
+    zlib
+    zstd
+  ];
+
   # Some tests fail due to I/O that is unfriendly with nix sandbox.
   checkFlags = [
     "--skip=builder::tests::block_number_node_config_test"
