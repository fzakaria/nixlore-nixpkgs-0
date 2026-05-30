From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorscan: drop pcre
Date: Sat, 30 May 2026 14:26:10 +0000
Message-ID: <525974.patch.f4da1f458e15@nixpkgs.nixlore.dev>
In-Reply-To: <525974@nixpkgs.nixlore.dev>
References: <525974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525974/commits/f4da1f458e15a76a3d8b8bf2a5c48ab5a7748a62
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre is only required for building chimera
---
 pkgs/by-name/ve/vectorscan/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 1e8beb5fef6d..2f7a23143f85 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -9,7 +9,6 @@
   python3,
   boost,
   sqlite,
-  pcre,
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
@@ -47,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     sqlite
-    pcre
   ];
 
   # FAT_RUNTIME bundles optimized implementations for different CPU extensions and uses CPUID to
