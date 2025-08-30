From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] colmap: drop libsForQt5.callPackage
Date: Sat, 30 Aug 2025 17:04:14 +0000
Message-ID: <438672.patch.7241a8f87e52@nixpkgs.nixlore.dev>
In-Reply-To: <438672@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672/commits/7241a8f87e5207310f68c6b9719e2d3b0493f841
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colmap/package.nix | 3 +--
 pkgs/top-level/all-packages.nix    | 1 -
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index 978bf006e751..107a59b5445d 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -11,7 +11,6 @@
   glog,
   libGLU,
   glew,
-  qtbase,
   flann,
   cgal,
   gmp,
@@ -71,7 +70,7 @@ stdenv'.mkDerivation rec {
       glog
       libGLU
       glew
-      qtbase
+      qt5.qtbase
       flann
       lz4
       cgal
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39136353d654..b4d37a7af0b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4546,7 +4546,6 @@ with pkgs;
     inherit (llvmPackages) lld stdenv;
   };
 
-  colmap = libsForQt5.callPackage ../by-name/co/colmap/package.nix { };
   colmapWithCuda = colmap.override { cudaSupport = true; };
 
   opensplatWithCuda = opensplat.override { cudaSupport = true; };
