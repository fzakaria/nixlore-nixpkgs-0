From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] rPackages.multibridge: fix dependencies
Date: Thu, 09 Jul 2026 14:49:52 +0000
Message-ID: <540016.patch.7c64d22781d1@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/7c64d22781d15631fef094193e9871bf75dfe551
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f3b2af27ee25..73dc4d21fa64 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1043,6 +1043,7 @@ let
       pkgs.pkg-config
       pkgs.gmp.dev
     ];
+    multibridge = [ pkgs.pkg-config ];
     RcppCWB = [
       pkgs.pkg-config
       pkgs.pcre2
@@ -1541,10 +1542,7 @@ let
     LCMCR = [ pkgs.gsl ];
     BNSP = [ pkgs.gsl ];
     scModels = [ pkgs.mpfr.dev ];
-    multibridge = with pkgs; [
-      pkg-config
-      mpfr.dev
-    ];
+    multibridge = [ pkgs.mpfr ];
     RcppCWB = with pkgs; [
       pcre.dev
       glib.dev
