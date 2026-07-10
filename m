From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] rPackages.flint: fix dependencies
Date: Fri, 10 Jul 2026 20:14:18 +0000
Message-ID: <540492.patch.34c11a84543b@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/34c11a84543b74396bfe06febb171ceee77229a0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a2e9e4e547cf..27384a599844 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -619,12 +619,7 @@ let
       cargo
       rustc
     ];
-    flint = with pkgs; [
-      pkg-config
-      gmp.dev
-      mpfr.dev
-      flint
-    ];
+    flint = [ pkgs.pkg-config ];
     flowPeaks = [ pkgs.gsl ];
     frailtyMMpen = [ pkgs.gsl ];
     fru = with pkgs; [
@@ -1277,6 +1272,11 @@ let
     fftwtools = [ pkgs.fftw ];
     fingerPro = [ pkgs.gsl ];
     flan = [ pkgs.gsl ];
+    flint = with pkgs; [
+      gmp
+      mpfr
+      flint
+    ];
     flowWorkspace = [ pkgs.zlib.dev ];
     fs = [ pkgs.libuv ];
     gaston = with pkgs; [ zlib.dev ];
