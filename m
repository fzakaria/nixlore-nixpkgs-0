From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] rPackages.HilbertVisGUI: mark as broken due to gtk2 dependency
Date: Sun, 09 Aug 2026 15:06:58 +0000
Message-ID: <550819.patch.778678f8d5af@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/778678f8d5af06d4fa02d0c81e3781565783cc37
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HilbertVisGUI depends on the deprecated gtk2 via gtkmm2.
gtk2 is deprecated and planned to be removed.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/development/r-modules/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2f079bbfeba5..0995481d1163 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -427,10 +427,6 @@ let
     DirichletMultinomial = [ pkgs.gsl ]; # for gsl-config
     GLAD = [ pkgs.gsl ]; # for gsl-config
     GPBayes = [ pkgs.gsl ]; # for gsl-config
-    HilbertVisGUI = with pkgs; [
-      pkg-config
-      which
-    ];
     JMcmprsk = [ pkgs.gsl ]; # for gsl-config
     KSgeneral = with pkgs; [ pkg-config ];
     LCMCR = [ pkgs.gsl ]; # for gsl-config
@@ -1068,7 +1064,6 @@ let
     HiCParser = [ pkgs.zlib ];
     HiCseg = [ pkgs.gsl ];
     HiSpaR = [ pkgs.armadillo ];
-    HilbertVisGUI = [ pkgs.gtkmm2 ];
     KFKSDS = [ pkgs.gsl ];
     KSgeneral = [ pkgs.fftw ];
     LOMAR = [ pkgs.gmp ];
@@ -1960,6 +1955,7 @@ let
     # keep-sorted start
     "HIBAG"
     "HierO"
+    "HilbertVisGUI" # depends on the deprecated gtk2 via gtkmm2
     "HiveR"
     "NetLogoR"
     "av"
@@ -2074,10 +2070,6 @@ let
       hardeningDisable = [ "format" ];
     });
 
-    HilbertVisGUI = old.HilbertVisGUI.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
-    });
-
     JavaGD = old.JavaGD.overrideAttrs (attrs: {
       preConfigure = ''
         export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
