From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.{RFIF,gridmicrotex}: fix build
Date: Mon, 20 Jul 2026 21:25:35 +0000
Message-ID: <543978.patch.6afb306f04b4@nixpkgs.nixlore.dev>
In-Reply-To: <543978@nixpkgs.nixlore.dev>
References: <543978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543978/commits/6afb306f04b41dd767377a5b5d4f63c75e457ef8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 91c6ece57b21..f25cf6df557e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -441,6 +441,7 @@ let
     RAppArmor = [ pkgs.pkg-config ];
     RCurl = [ pkgs.curl ]; # for curl-config
     RDieHarder = [ pkgs.gsl ]; # for gsl-config
+    RFIF = [ pkgs.pkg-config ];
     RGtk2 = [ pkgs.pkg-config ];
     RJMCMCNucleosomes = [ pkgs.gsl ]; # for gsl-config
     RKHSMetaMod = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -670,6 +671,7 @@ let
     ];
     git2r = [ pkgs.pkg-config ];
     glpkAPI = [ pkgs.glpk ]; # detects prefix from glpsol binary
+    gridmicrotex = [ pkgs.pkg-config ];
     gsl = [ pkgs.gsl ]; # for gsl-config
     gslnls = [ pkgs.gsl ]; # for gsl-config
     h3o = with pkgs; [
@@ -1019,6 +1021,7 @@ let
       freetype
     ];
     RAppArmor = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libapparmor ];
+    RFIF = [ pkgs.fftw ];
     RGtk2 = [ pkgs.gtk2 ];
     RITCH = [ pkgs.zlib ];
     RKHSMetaMod = [ pkgs.gsl ];
@@ -1278,6 +1281,7 @@ let
     gpg = [ pkgs.gpgme ];
     gpuMagic = [ pkgs.ocl-icd ];
     gridGraphics = [ pkgs.which ];
+    gridmicrotex = [ pkgs.freetype ];
     h5vc = with pkgs; [
       zlib
       bzip2
