From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] i3blocks-gaps: modernize derivation
Date: Wed, 18 Feb 2026 16:33:13 +0000
Message-ID: <491803.patch.ec2aff21c23e@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/ec2aff21c23eaa04fc5ca59dded602cc56fcd090
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3blocks-gaps/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/i3/i3blocks-gaps/package.nix b/pkgs/by-name/i3/i3blocks-gaps/package.nix
index 347242655347..b25227aab0aa 100644
--- a/pkgs/by-name/i3/i3blocks-gaps/package.nix
+++ b/pkgs/by-name/i3/i3blocks-gaps/package.nix
@@ -31,7 +31,7 @@ let
   contains_any = l1: l2: 0 < lib.length (lib.intersectLists l1 l2);
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "i3blocks-gaps";
   version = "1.4";
 
@@ -39,13 +39,13 @@ stdenv.mkDerivation rec {
     owner = "Airblader";
     repo = "i3blocks-gaps";
     rev = "4cfdf93c75f729a2c96d471004d31734e923812f";
-    sha256 = "0v9307ij8xzwdaxay3r75sd2cp453s3qb6q7dy9fks2p6wwqpazi";
+    hash = "sha256-8auLOTdX6OmSbwebhYcehVwmmi4nD6+6avx3JOMBI20=";
   };
 
   makeFlags = [ "all" ];
   installFlags = [
     "PREFIX=\${out}"
-    "VERSION=${version}"
+    "VERSION=${finalAttrs.version}"
   ];
 
   buildInputs = lib.optional (contains_any scripts perlscripts) perl;
@@ -81,4 +81,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ carlsverre ];
     platforms = lib.platforms.linux;
   };
-}
+})
