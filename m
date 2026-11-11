From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] solana-cli: fix build with system zstd and jemalloc
Date: Wed, 11 Nov 2026 13:05:05 +0000
Message-ID: <586704.patch.0a70b5c591c8@nixpkgs.nixlore.dev>
In-Reply-To: <586704@nixpkgs.nixlore.dev>
References: <586704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586704/commits/0a70b5c591c851d15ed44f24185f91d0924101ec
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/so/solana-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index c298a02013f3..060d827a54d9 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -15,6 +15,8 @@
   libclang,
   libusb1,
   rocksdb,
+  rust-jemalloc-sys-unprefixed,
+  zstd,
   # Taken from https://github.com/anza-xyz/agave/blob/master/scripts/agave-build-lists.sh
   solanaPkgs ? [
     "solana"
@@ -87,6 +89,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     clang
     libclang
     libusb1
+    rust-jemalloc-sys-unprefixed
+    zstd
     rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
