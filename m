From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] rPackages.ModelMetrics: fix missing openmp dependency
Date: Wed, 12 Aug 2026 22:46:21 +0000
Message-ID: <552051.patch.3921cb2f5251@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/3921cb2f525191eb9ca9d8be951281a6b5c5490f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c27597586c02..745bd837c87b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -430,7 +430,6 @@ let
     JMcmprsk = [ pkgs.gsl ]; # for gsl-config
     KSgeneral = with pkgs; [ pkg-config ];
     LCMCR = [ pkgs.gsl ]; # for gsl-config
-    ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     PEPBVS = [ pkgs.gsl ]; # for gsl-config
     PICS = [ pkgs.gsl ];
     QF = [ pkgs.gsl ]; # for gsl-config
@@ -1073,6 +1072,7 @@ let
       ncurses
       zlib
     ];
+    ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     NanoMethViz = [ pkgs.zlib ];
     OpenCL = with pkgs; [
       opencl-clhpp
