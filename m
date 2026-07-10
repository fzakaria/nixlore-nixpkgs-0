From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] rPackages.abn: fix dependencies
Date: Fri, 10 Jul 2026 20:13:58 +0000
Message-ID: <540492.patch.df32dfe2d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/df32dfe2d4e6412ae430128b4c3ebc6ac378db91
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 248819790af5..a53951b2235d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -504,7 +504,10 @@ let
       pkg-config
       libxml2 # for xml2-config
     ];
-    abn = [ pkgs.gsl ];
+    abn = with pkgs; [
+      gsl # for gsl-config
+      jags
+    ];
     adimpro = [ pkgs.imagemagick ];
     affyPLM = [ pkgs.zlib.dev ];
     affyio = [ pkgs.zlib.dev ];
@@ -1197,7 +1200,6 @@ let
     ];
     XVector = [ pkgs.zlib ];
     XYomics = [ pkgs.boost ];
-    abn = [ pkgs.jags ];
     adbcpostgresql = with pkgs; [
       readline.dev
       zlib.dev
