From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libre-caslon: move to finalAttrs
Date: Sun, 26 Apr 2026 22:13:01 +0000
Message-ID: <513799.patch.973fe31df904@nixpkgs.nixlore.dev>
In-Reply-To: <513799@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799/commits/973fe31df9042cc24618ab61745bf6276292386d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-caslon/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
index b2b6d1d5c74b..6fa737081a6b 100644
--- a/pkgs/by-name/li/libre-caslon/package.nix
+++ b/pkgs/by-name/li/libre-caslon/package.nix
@@ -5,7 +5,7 @@
   installFonts,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libre-caslon";
   version = "1.002";
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
       owner = "impallari";
       repo = "Libre-Caslon-Text";
       rev = "c31e21f7e8cf91f18d90f778ce20e66c68219c74";
-      name = "libre-caslon-text-${version}-src";
+      name = "libre-caslon-text-${finalAttrs.version}-src";
       sha256 = "0zczv9qm8cgc7w1p64mnf0p0fi7xv89zhf1zzf1qcna15kbgc705";
     })
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
       owner = "impallari";
       repo = "Libre-Caslon-Display";
       rev = "3491f6a9cfde2bc15e736463b0bc7d93054d5da1";
-      name = "libre-caslon-display-${version}-src";
+      name = "libre-caslon-display-${finalAttrs.version}-src";
       sha256 = "12jrny3y8w8z61lyw470drnhliji5b24lgxap4w3brp6z3xjph95";
     })
   ];
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     install -Dm444 \
-      libre-caslon-text-${version}-src/{README.md,FONTLOG.txt} \
-      -t $out/share/doc/${pname}-${version}
+      libre-caslon-text-${finalAttrs.version}-src/{README.md,FONTLOG.txt} \
+      -t $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
   '';
 
   outputHashAlgo = "sha256";
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ pancaek ];
     platforms = lib.platforms.all;
   };
-}
+})
