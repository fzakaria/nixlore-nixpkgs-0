From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgm2x: Pin to old C standard
Date: Wed, 15 Apr 2026 13:51:25 +0000
Message-ID: <510311.patch.afa88a05b3bb@nixpkgs.nixlore.dev>
In-Reply-To: <510311@nixpkgs.nixlore.dev>
References: <510311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510311/commits/afa88a05b3bb2db11f4a47ea021f6464fbbcbe02
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tries to typedef bool, which is no longer allowed in current standards.
---
 pkgs/by-name/vg/vgm2x/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index 3afea59c59ac..cae08d43f195 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Makefile \
+      --replace-fail 'CFLAGS=' 'CFLAGS=-std=gnu99 ' \
       --replace-fail 'pkg-config' "$PKG_CONFIG"
   '';
 
