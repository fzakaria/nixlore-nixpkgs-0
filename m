From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] rPackages.chebpol: mostly fix dependencies
Date: Thu, 09 Jul 2026 14:50:12 +0000
Message-ID: <540016.patch.228ba6f0855d@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/228ba6f0855d88f0a189c68613f50e4d08fddb16
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d232f96b1dc4..5fba129a5f19 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -479,7 +479,7 @@ let
     cairoDevice = [ pkgs.pkg-config ];
     Cairo = [ pkgs.pkg-config ];
     Cardinal = [ pkgs.which ];
-    chebpol = [ pkgs.fftw.dev ];
+    chebpol = [ pkgs.pkg-config ];
     ChemmineOB = [ pkgs.pkg-config ];
     ciflyr = with pkgs; [
       cargo
@@ -1194,7 +1194,10 @@ let
     apsimx = [ pkgs.which ];
     cairoDevice = [ pkgs.gtk2 ];
     CBN2Path = [ pkgs.gsl ];
-    chebpol = [ pkgs.pkg-config ];
+    chebpol = with pkgs; [
+      fftw
+      gsl
+    ];
     baseline = [ pkgs.lapack ];
     eds = [ pkgs.zlib.dev ];
     iscream = with pkgs; [
