From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] rPackages.RationalMatrix: fix dependencies
Date: Fri, 10 Jul 2026 20:13:37 +0000
Message-ID: <540492.patch.00de3abb4d51@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/00de3abb4d51c39ab065de057746bd120e3b8796
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 420e49b2fd40..fd51e41410da 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -448,10 +448,7 @@ let
     ];
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
-    RationalMatrix = [
-      pkgs.pkg-config
-      pkgs.gmp.dev
-    ];
+    RationalMatrix = [ pkgs.pkg-config ];
     Rbwa = [ pkgs.zlib.dev ];
     RcppCNPy = [ pkgs.zlib.dev ];
     RcppCWB = [
@@ -1122,6 +1119,7 @@ let
       zlib
     ];
     Rarr = [ pkgs.zlib.dev ];
+    RationalMatrix = [ pkgs.gmp ];
     Rbowtie = with pkgs; [ zlib.dev ];
     Rbowtie2 = [ pkgs.zlib.dev ];
     RcppAlgos = [ pkgs.gmp.dev ];
