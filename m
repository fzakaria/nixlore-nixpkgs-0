From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] rPackages.RNetCDF: fix dependencies
Date: Fri, 10 Jul 2026 20:13:32 +0000
Message-ID: <540492.patch.c1939e4249a3@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/c1939e4249a3c1feb4679177eec2192ef0d1d1f8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index dd2ae0044baf..dd76bc35e626 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -441,10 +441,7 @@ let
     RGtk2 = [ pkgs.pkg-config ];
     RJMCMCNucleosomes = [ pkgs.gsl ]; # for gsl-config
     RMySQL = [ pkgs.libmysqlclient ]; # for mysql_config
-    RNetCDF = with pkgs; [
-      netcdf
-      udunits
-    ];
+    RNetCDF = [ pkgs.pkg-config ];
     RODBC = [ pkgs.libiodbc ];
     RPesto = with pkgs; [
       cargo
@@ -1109,6 +1106,10 @@ let
     RKHSMetaMod = [ pkgs.gsl ];
     RMariaDB = [ pkgs.libmysqlclient.dev ];
     RMark = [ pkgs.which ];
+    RNetCDF = with pkgs; [
+      netcdf
+      udunits
+    ];
     RNifti = [ pkgs.zlib ];
     RNiftyReg = [ pkgs.zlib ];
     RPostgres = with pkgs; [ libpq ];
