From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] rPackages.RcppZiggurat: fix dependencies
Date: Fri, 10 Jul 2026 20:13:43 +0000
Message-ID: <540492.patch.19bf7279555a@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/19bf7279555aae8f881d963d99602683046fc6fb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index fe215459a648..dc620841d1fa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -461,7 +461,7 @@ let
       cmake
       pkg-config
     ];
-    RcppZiggurat = [ pkgs.gsl ];
+    RcppZiggurat = [ pkgs.gsl ]; # for gsl-config
     Rglpk = [ pkgs.glpk ];
     Rhdf5lib = with pkgs; [
       cmake
@@ -1133,6 +1133,7 @@ let
       hwloc
       hdf5.dev
     ];
+    RcppZiggurat = [ pkgs.gsl ];
     Rfastp = with pkgs; [
       xz.dev
       bzip2.dev
