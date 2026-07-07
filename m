From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/47] rPackages.{unix,RAppArmor}: use libapparmor
Date: Tue, 07 Jul 2026 15:56:15 +0000
Message-ID: <539315.patch.6e5e7484d699@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/6e5e7484d6991b152fdcdb9bafc21dd9a5277c80
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 60744796a5d9..3499e1889fd3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -435,7 +435,7 @@ let
     PICS = [ pkgs.gsl ];
     QF = [ pkgs.gsl ]; # for gsl-config
     R2SWF = [ pkgs.pkg-config ];
-    RAppArmor = [ pkgs.libapparmor ];
+    RAppArmor = [ pkgs.pkg-config ];
     RCurl = [ pkgs.curl ]; # for curl-config
     RDieHarder = [ pkgs.gsl ];
     RGtk2 = [ pkgs.pkg-config ];
@@ -967,6 +967,7 @@ let
       expat
     ];
     unigd = [ pkgs.pkg-config ];
+    unix = [ pkgs.pkg-config ];
     unsum = with pkgs; [
       cargo
       rustc
@@ -1106,6 +1107,7 @@ let
       libpng
       freetype
     ];
+    RAppArmor = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libapparmor ];
     RGtk2 = [ pkgs.gtk2 ];
     RITCH = [ pkgs.zlib.dev ];
     RKHSMetaMod = [ pkgs.gsl ];
@@ -1616,6 +1618,7 @@ let
         libxdmcp
       ];
     units = [ pkgs.udunits ];
+    unix = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libapparmor ];
     unrtf = with pkgs; [
       bzip2.dev
       icu.dev
@@ -1992,9 +1995,11 @@ let
     });
 
     RAppArmor = old.RAppArmor.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        LIBAPPARMOR_HOME = pkgs.libapparmor;
-      };
+      postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+        # ignore apparmor detection logic
+        substituteInPlace configure \
+          --replace-fail '[ ! -e "/sys/module/apparmor" ]' 'false'
+      '';
     });
 
     RBioFormats = old.RBioFormats.overrideAttrs (attrs: {
@@ -3131,6 +3136,14 @@ let
       patches = [ ./patches/universalmotif.patch ];
     });
 
+    unix = old.unix.overrideAttrs (attrs: {
+      postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+        # ignore apparmor detection logic
+        substituteInPlace configure \
+          --replace-fail '[ ! -d "/sys/module/apparmor" ]' 'false'
+      '';
+    });
+
     unsum = old.unsum.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
