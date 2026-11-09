From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbolicator: fix build with system jemalloc
Date: Mon, 09 Nov 2026 16:00:04 +0000
Message-ID: <585543.patch.96bf2c616101@nixpkgs.nixlore.dev>
In-Reply-To: <585543@nixpkgs.nixlore.dev>
References: <585543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585543/commits/96bf2c6161016a5561d8bebf5643c96f83dae5d5
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/sy/symbolicator/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sy/symbolicator/package.nix b/pkgs/by-name/sy/symbolicator/package.nix
index 25f11c3d655b..45bbb2d1a20f 100644
--- a/pkgs/by-name/sy/symbolicator/package.nix
+++ b/pkgs/by-name/sy/symbolicator/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   bzip2,
   openssl,
+  rust-jemalloc-sys-unprefixed,
   zstd,
 }:
 
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bzip2
     openssl
+    rust-jemalloc-sys-unprefixed
     zstd
   ];
 
