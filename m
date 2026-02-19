From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] rPackages.BigDataStatMeth: fix build
Date: Thu, 19 Feb 2026 22:54:34 +0000
Message-ID: <492288.patch.aab80bb1db95@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/aab80bb1db9548957ff0512f22b8accb0e53ea2b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index b4fdff907826..0d311c5ac7c8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -467,6 +467,7 @@ let
       which
     ];
     bio3d = [ pkgs.zlib ];
+    BigDataStatMeth = [ pkgs.pkg-config ];
     BiocCheck = [ pkgs.which ];
     Biostrings = [ pkgs.zlib ];
     blosc = [ pkgs.pkg-config ];
@@ -1549,6 +1550,7 @@ let
     PROJ = [ pkgs.proj.dev ];
     RcppAlgos = [ pkgs.gmp.dev ];
     RcppBigIntAlgos = [ pkgs.gmp.dev ];
+    BigDataStatMeth = [ pkgs.zlib ];
     spaMM = [ pkgs.gsl ];
     shrinkTVP = [ pkgs.gsl ];
     sbrl = with pkgs; [
@@ -3163,6 +3165,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    BigDataStatMeth = old.BigDataStatMeth.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
+    });
+
     RPesto = old.RPesto.overrideAttrs (_: {
       preConfigure = "patchShebangs configure";
     });
