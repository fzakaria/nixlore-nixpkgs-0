From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] undmg: use zlib without separate static output
Date: Sat, 07 Mar 2026 09:01:18 +0000
Message-ID: <497493.patch.9ee26b240fb5@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493/commits/9ee26b240fb562c6df3e24633b0b7df65da32efb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/undmg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/undmg/package.nix b/pkgs/by-name/un/undmg/package.nix
index aaba98314af9..4fe687a0f725 100644
--- a/pkgs/by-name/un/undmg/package.nix
+++ b/pkgs/by-name/un/undmg/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  zlib' = zlib.override { shared = true; };
+  zlib' = zlib.override { splitStaticOutput = false; };
 in
 stdenv.mkDerivation {
   pname = "undmg";
