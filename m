From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tinc: modernize derivation
Date: Sat, 30 May 2026 13:46:54 +0000
Message-ID: <525959.patch.98b7f1b21525@nixpkgs.nixlore.dev>
In-Reply-To: <525959@nixpkgs.nixlore.dev>
References: <525959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525959/commits/98b7f1b2152517be5c91d25ee93d88a02965a4d5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/tinc/default.nix b/pkgs/tools/networking/tinc/default.nix
index 85722207bea4..90a633dd49a4 100644
--- a/pkgs/tools/networking/tinc/default.nix
+++ b/pkgs/tools/networking/tinc/default.nix
@@ -7,13 +7,13 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.0.36";
   pname = "tinc";
 
   src = fetchurl {
-    url = "https://www.tinc-vpn.org/packages/tinc-${version}.tar.gz";
-    sha256 = "021i2sl2mjscbm8g59d7vs74iw3gf0m48wg7w3zhwj6czarkpxs0";
+    url = "https://www.tinc-vpn.org/packages/tinc-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QPc7s/rMSA7/4OdxRCpwb/BIjt6npfJQXUzLKqgWMQg=";
   };
 
   buildInputs = [
@@ -42,4 +42,4 @@ stdenv.mkDerivation rec {
     mainProgram = "tincd";
     platforms = lib.platforms.unix;
   };
-}
+})
