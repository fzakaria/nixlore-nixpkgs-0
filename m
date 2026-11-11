From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] solana-agave: fix build with system zstd and jemalloc
Date: Wed, 11 Nov 2026 13:05:04 +0000
Message-ID: <586704.patch.e63286700a2e@nixpkgs.nixlore.dev>
In-Reply-To: <586704@nixpkgs.nixlore.dev>
References: <586704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586704/commits/e63286700a2e12bfa9129aa50a904a7ff671ead1
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/so/solana-agave/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
index 05d09a562e57..80916c8b4c15 100644
--- a/pkgs/by-name/so/solana-agave/package.nix
+++ b/pkgs/by-name/so/solana-agave/package.nix
@@ -18,6 +18,8 @@
   llvm,
   llvmPackages,
   rocksdb,
+  rust-jemalloc-sys-unprefixed,
+  zstd,
   nix-update-script,
 }:
 
@@ -49,6 +51,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     libz
+    rust-jemalloc-sys-unprefixed
+    zstd
     rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ]
