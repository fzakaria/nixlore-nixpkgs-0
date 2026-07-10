From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] rPackages.RcppCWB: fix dependencies
Date: Fri, 10 Jul 2026 20:13:40 +0000
Message-ID: <540492.patch.296f2ffc4c03@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/296f2ffc4c03d7937676185ae8617f407ed2616b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5a032549b580..3192a3507519 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -449,9 +449,9 @@ let
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
     RationalMatrix = [ pkgs.pkg-config ];
-    RcppCWB = [
-      pkgs.pkg-config
-      pkgs.pcre2
+    RcppCWB = with pkgs; [
+      pkg-config
+      pcre2 # for pcre2-config
     ];
     RcppDPR = [ pkgs.gsl ];
     RcppGSL = [ pkgs.gsl ];
@@ -1125,8 +1125,8 @@ let
     RcppBigIntAlgos = [ pkgs.gmp.dev ];
     RcppCNPy = [ pkgs.zlib ];
     RcppCWB = with pkgs; [
-      pcre.dev
-      glib.dev
+      pcre2
+      glib
     ];
     RcppMeCab = [ pkgs.mecab ];
     RcppPlanc = with pkgs; [
