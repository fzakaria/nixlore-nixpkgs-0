From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/42] rPackages.cartogramR: fix dependencies
Date: Thu, 09 Jul 2026 14:49:58 +0000
Message-ID: <540016.patch.b960396e984a@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/b960396e984a6c45ec2e65b15c0df4fd51ff6c36
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index cff6b86302a7..f07544d22457 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -659,6 +659,7 @@ let
     rvg = [ pkgs.libpng.dev ];
     SuperGauss = [ pkgs.pkg-config ];
     ravetools = [ pkgs.pkg-config ];
+    cartogramR = [ pkgs.pkg-config ];
     MAGEE = [
       pkgs.zlib.dev
       pkgs.bzip2.dev
@@ -1236,10 +1237,7 @@ let
     SuperGauss = [ pkgs.fftw ];
     ravetools = [ pkgs.fftw ];
     specklestar = [ pkgs.fftw.dev ];
-    cartogramR = with pkgs; [
-      fftw.dev
-      pkg-config
-    ];
+    cartogramR = [ pkgs.fftw ];
     Rhdf5lib = with pkgs; [
       curl
       zlib.dev
