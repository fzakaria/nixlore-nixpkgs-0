From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages.npRmpi: fix build
Date: Tue, 21 Jul 2026 11:19:53 +0000
Message-ID: <544154.patch.c9d38ac66240@nixpkgs.nixlore.dev>
In-Reply-To: <544154@nixpkgs.nixlore.dev>
References: <544154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544154/commits/c9d38ac66240514f6d55112db59e5bfd6e326eaa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7c093f2200c..1758006975e5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -752,6 +752,10 @@ let
     ncdf4 = [ pkgs.netcdf ]; # for nc-config
     neojags = [ pkgs.pkg-config ];
     nloptr = [ pkgs.pkg-config ];
+    npRmpi = with pkgs; [
+      pkg-config
+      prrte
+    ];
     odbc = [ pkgs.pkg-config ];
     opencv = [ pkgs.pkg-config ];
     orbweaver = with pkgs; [
@@ -1430,6 +1434,7 @@ let
     ndjson = [ pkgs.zlib ];
     neojags = [ pkgs.jags ];
     nloptr = [ pkgs.nlopt ];
+    npRmpi = [ pkgs.mpi ];
     odbc = [ pkgs.unixodbc ];
     oligo = [ pkgs.zlib ];
     otelsdk = with pkgs; [
