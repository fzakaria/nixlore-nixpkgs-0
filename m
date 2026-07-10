From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] rPackages.DiffBind: fix dependencies
Date: Fri, 10 Jul 2026 20:13:09 +0000
Message-ID: <540492.patch.130b6d5a3722@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/130b6d5a372226a1c8d2d972867830045e312af3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c4aeb057fc22..194c58d19b36 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -423,11 +423,6 @@ let
     Cardinal = [ pkgs.which ];
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
-    DiffBind = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
-    ];
     EMCluster = [ pkgs.lapack ];
     Formula = [ pkgs.gmp ];
     GLAD = [ pkgs.gsl ];
@@ -1075,7 +1070,11 @@ let
       pkgs.lapack
       pkgs.blas
     ];
-    DiffBind = with pkgs; [ zlib.dev ];
+    DiffBind = with pkgs; [
+      zlib
+      xz
+      bzip2
+    ];
     DirichletMultinomial = with pkgs; [ gsl ];
     DropletUtils = [ pkgs.zlib.dev ];
     EHRmuse = [ pkgs.gsl.dev ];
