From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdash: fixup build after splitting SDL2_image.dev
Date: Thu, 02 Jul 2026 09:26:09 +0000
Message-ID: <537744.patch.efde7a3258cc@nixpkgs.nixlore.dev>
In-Reply-To: <537744@nixpkgs.nixlore.dev>
References: <537744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537744/commits/efde7a3258cc1a8a40b29b1f2957fb47fd40782d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/334079445/nixlog/1/tail
Broken by commit 7eb5bba1b9967 / merge #536473 7c191cfee4f4
---
 pkgs/by-name/gd/gdash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdash/package.nix b/pkgs/by-name/gd/gdash/package.nix
index d844cbb45fbe..d2498412156d 100644
--- a/pkgs/by-name/gd/gdash/package.nix
+++ b/pkgs/by-name/gd/gdash/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_image
   ];
 
-  env.NIX_CFLAGS_COMPILE = " -I${SDL2_image}/include/SDL2";
+  env.NIX_CFLAGS_COMPILE = " -I${lib.getInclude SDL2_image}/include/SDL2";
 
   doCheck = true;
 
