From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] explain: `finalAttrs`
Date: Fri, 31 Jul 2026 01:28:15 +0000
Message-ID: <547609.patch.69844398964b@nixpkgs.nixlore.dev>
In-Reply-To: <547609@nixpkgs.nixlore.dev>
References: <547609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547609/commits/69844398964b94ce6806ffb1dc724baa00bd8347
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not change the derivation
---
 pkgs/by-name/ex/explain/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ex/explain/package.nix b/pkgs/by-name/ex/explain/package.nix
index c74ab14649a1..c78707b4a050 100644
--- a/pkgs/by-name/ex/explain/package.nix
+++ b/pkgs/by-name/ex/explain/package.nix
@@ -13,19 +13,19 @@
   libcap,
   lsof,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "explain";
   version = "1.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/libexplain/libexplain-${version}.tar.gz";
+    url = "mirror://sourceforge/libexplain/libexplain-${finalAttrs.version}.tar.gz";
     hash = "sha256-KIY7ZezMdJNOI3ysQTZMs8GALDbJ4jGO0EF0YP7oP4A=";
   };
 
   patches =
     let
       debian-src = "https://sources.debian.org/data/main";
-      debian-ver = "${version}.D001-17";
+      debian-ver = "${finalAttrs.version}.D001-17";
       debian-patch =
         fname: hash:
         fetchpatch {
@@ -80,4 +80,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ McSinyx ];
     platforms = lib.platforms.unix;
   };
-}
+})
