From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] rPackages.hypergeo2: fix dependencies
Date: Fri, 10 Jul 2026 20:14:31 +0000
Message-ID: <540492.patch.f1e6253b4a22@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/f1e6253b4a22e4e93efe741d7231070237cd03bd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 585c1c03f5be..be0ea5e0016f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -658,11 +658,7 @@ let
       pkgs.which
       pkgs.cmake
     ];
-    hypergeo2 = with pkgs; [
-      gmp.dev
-      mpfr.dev
-      pkg-config
-    ];
+    hypergeo2 = [ pkgs.pkg-config ];
     iBMQ = [ pkgs.gsl ];
     image_CannyEdges = with pkgs; [
       fftw.dev
@@ -1306,6 +1302,10 @@ let
     haven = [ pkgs.zlib ];
     hipread = [ pkgs.zlib.dev ];
     httpuv = [ pkgs.zlib ];
+    hypergeo2 = with pkgs; [
+      gmp
+      mpfr
+    ];
     igraph = with pkgs; [
       gmp
       libxml2.dev
