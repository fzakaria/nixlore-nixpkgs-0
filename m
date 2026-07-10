From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] rPackages.MAGEE: fix dependencies
Date: Fri, 10 Jul 2026 20:13:24 +0000
Message-ID: <540492.patch.c40de0423b22@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/c40de0423b227ea5e167b7675f343426384a3ded
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 59f5cf18adb9..b4508f5b95fd 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -430,10 +430,6 @@ let
       which
     ];
     KSgeneral = with pkgs; [ pkg-config ];
-    MAGEE = [
-      pkgs.zlib.dev
-      pkgs.bzip2.dev
-    ];
     ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     NanoMethViz = [ pkgs.zlib.dev ];
     PEPBVS = [ pkgs.gsl ];
@@ -1082,6 +1078,10 @@ let
     LCMCR = [ pkgs.gsl ];
     LOMAR = [ pkgs.gmp ];
     Libra = [ pkgs.gsl ];
+    MAGEE = with pkgs; [
+      zlib
+      bzip2
+    ];
     MedianaDesigner = [ pkgs.zlib.dev ];
     MethScope = with pkgs; [
       ncurses
