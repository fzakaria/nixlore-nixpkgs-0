From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vessel: modernize derivation
Date: Tue, 17 Mar 2026 00:01:23 +0000
Message-ID: <500560.patch.b51d5cb76049@nixpkgs.nixlore.dev>
In-Reply-To: <500560@nixpkgs.nixlore.dev>
References: <500560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500560/commits/b51d5cb760490ffde4c63ab692e7d8c7e9a54a48
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vessel/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/vessel/package.nix b/pkgs/by-name/ve/vessel/package.nix
index b74d241d493d..6dcfa5521d00 100644
--- a/pkgs/by-name/ve/vessel/package.nix
+++ b/pkgs/by-name/ve/vessel/package.nix
@@ -4,21 +4,21 @@
   pkgsi686Linux,
 }:
 
-pkgsi686Linux.stdenv.mkDerivation rec {
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "vessel";
   version = "12082012";
 
   goBuyItNow = ''
     We cannot download the full version automatically, as you require a license.
     Once you bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://$PWD/vessel-${version}-bin" in the
+    You can do this by using "nix-prefetch-url file://$PWD/vessel-${finalAttrs.version}-bin" in the
     directory where you saved it.
   '';
 
   src = requireFile {
-    message = goBuyItNow;
-    name = "vessel-${version}-bin";
-    sha256 = "1vpwcrjiln2mx43h7ib3jnccyr3chk7a5x2bw9kb4lw8ycygvg96";
+    message = finalAttrs.goBuyItNow;
+    name = "vessel-${finalAttrs.version}-bin";
+    hash = "sha256-Jr39PPOIU7Jm4kv0os6EbGTPmJVjxQMH6VVYGmVm/O4=";
   };
 
   ld_preload = ./isatty.c;
@@ -92,4 +92,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ jcumming ];
   };
 
-}
+})
