From: "Santiago Fraire Willemoes" <santiwilly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdrant: fix build no vendor zstd
Date: Sat, 14 Nov 2026 15:04:21 +0000
Message-ID: <588220.patch.bf30a656d7e3@nixpkgs.nixlore.dev>
In-Reply-To: <588220@nixpkgs.nixlore.dev>
References: <588220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588220/commits/bf30a656d7e3aaa3bfc2b5353f2650489e126e4a
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdrant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qd/qdrant/package.nix b/pkgs/by-name/qd/qdrant/package.nix
index 963b8fa09411..d74e588477d5 100644
--- a/pkgs/by-name/qd/qdrant/package.nix
+++ b/pkgs/by-name/qd/qdrant/package.nix
@@ -10,6 +10,7 @@
   rust-jemalloc-sys-unprefixed,
   versionCheckHook,
   nix-update-script,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     rust-jemalloc-sys
     rust-jemalloc-sys-unprefixed
+    zstd
   ];
 
   # Needed to get openssl-sys to use pkg-config.
