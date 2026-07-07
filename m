From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/47] rPackages.npRmpi: fix build
Date: Tue, 07 Jul 2026 15:56:46 +0000
Message-ID: <539315.patch.ab1fe49f69d7@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/ab1fe49f69d70146e58acdbdd7df15844d12c8ea
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2ebc1fc3929d..16c0ecc93f62 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -777,6 +777,10 @@ let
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
@@ -1481,6 +1485,7 @@ let
     ndjson = [ pkgs.zlib ];
     neojags = [ pkgs.jags ];
     nloptr = [ pkgs.nlopt ];
+    npRmpi = [ pkgs.mpi ];
     odbc = [ pkgs.unixodbc ];
     oligo = [ pkgs.zlib ];
     otelsdk = with pkgs; [
