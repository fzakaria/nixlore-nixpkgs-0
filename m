From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] rPackages.rjags: fix dependencies
Date: Fri, 10 Jul 2026 20:13:57 +0000
Message-ID: <540492.patch.dc8c3136e0be@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/dc8c3136e0be34c30ed060e4ff9422633352be1c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 07fa91f70574..248819790af5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -815,7 +815,7 @@ let
     rgeos = [ pkgs.geos ];
     rhdf5 = [ pkgs.zlib ];
     ridge = [ pkgs.gsl ];
-    rjags = [ pkgs.jags ];
+    rjags = [ pkgs.pkg-config ];
     rlas = [ pkgs.pkg-config ];
     rmatio = [
       pkgs.zlib.dev
@@ -1479,6 +1479,7 @@ let
       zlib.dev
       bzip2.dev
     ];
+    rjags = [ pkgs.jags ];
     rlas = with pkgs; [
       boost
       gdal
