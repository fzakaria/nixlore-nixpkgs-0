From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] rPackages.{RFIF,gridmicrotex}: fix build
Date: Tue, 07 Jul 2026 15:56:44 +0000
Message-ID: <539315.patch.9b2b89eeca7a@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/9b2b89eeca7aac1db04d1dbde973acee32a6571e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 925ab5733301..0299cf27319b 100644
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
@@ -680,6 +681,7 @@ let
     ];
     git2r = [ pkgs.pkg-config ];
     glpkAPI = [ pkgs.glpk ]; # detects prefix from glpsol binary
+    gridmicrotex = [ pkgs.pkg-config ];
     gsl = [ pkgs.gsl ]; # for gsl-config
     gslnls = [ pkgs.gsl ]; # for gsl-config
     h3o = with pkgs; [
@@ -1043,6 +1045,7 @@ let
       freetype
     ];
     RAppArmor = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libapparmor ];
+    RFIF = [ pkgs.fftw ];
     RGtk2 = [ pkgs.gtk2 ];
     RITCH = [ pkgs.zlib ];
     RKHSMetaMod = [ pkgs.gsl ];
@@ -1307,6 +1310,7 @@ let
     gpg = [ pkgs.gpgme ];
     gpuMagic = [ pkgs.ocl-icd ];
     gridGraphics = [ pkgs.which ];
+    gridmicrotex = [ pkgs.freetype ];
     h5vc = with pkgs; [
       zlib
       bzip2
