From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] rPackages.{tantivyr,telegramR,uqsa}: fix build
Date: Tue, 20 Oct 2026 12:02:48 +0000
Message-ID: <576371.patch.f994cbb318be@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/f994cbb318be3b04c964057329bd5294e1608d66
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 05b7498ec376..2fe695f62caa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -991,6 +991,11 @@ let
     sysfonts = [ pkgs.pkg-config ];
     systemfonts = [ pkgs.pkg-config ];
     talib = [ pkgs.pkg-config ];
+    tantivyr = with pkgs; [
+      cargo
+      rustc
+    ];
+    telegramR = [ pkgs.pkg-config ];
     tergo = with pkgs; [
       cargo
       rustc
@@ -1021,6 +1026,7 @@ let
       cargo
       rustc
     ];
+    uqsa = [ pkgs.pkg-config ];
     uuidx = with pkgs; [
       cargo
       rustc
@@ -1834,6 +1840,7 @@ let
       zlib
       zstd
     ];
+    uqsa = [ pkgs.gsl ];
     vapour = [ pkgs.proj ];
     vcfR = with pkgs; [ zlib ];
     vcfppR = with pkgs; [
