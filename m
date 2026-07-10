From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] rPackages.diversitree: fix dependencies
Date: Fri, 10 Jul 2026 20:14:12 +0000
Message-ID: <540492.patch.519116845c0b@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/519116845c0b286727faa90edd91f7a65a59fbbc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 893145a8fe72..3d80ef452408 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -595,10 +595,7 @@ let
       rustc
     ];
     diseq = [ pkgs.gsl ]; # for gsl-config
-    diversitree = with pkgs; [
-      gsl
-      fftw
-    ];
+    diversitree = [ pkgs.gsl ]; # for gsl-config
     dynr = [ pkgs.gsl ];
     eaf = [ pkgs.gsl ];
     exactextractr = [ pkgs.geos ];
@@ -1267,6 +1264,7 @@ let
       xz.dev
       bzip2.dev
     ];
+    diversitree = [ pkgs.fftw ];
     divest = [ pkgs.zlib.dev ];
     econetwork = [ pkgs.gsl ];
     eds = [ pkgs.zlib.dev ];
