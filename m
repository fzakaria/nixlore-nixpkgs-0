From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] rPackages.{DDIwR,xmlrectr,zmij}: fix build
Date: Tue, 20 Oct 2026 12:02:47 +0000
Message-ID: <576371.patch.5c8018e30ab7@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/5c8018e30ab7ab1c0b53b21f178493a931de26a3
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7e7e1167e1ae..05b7498ec376 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1044,6 +1044,7 @@ let
       rustc
     ];
     xml2 = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
+    xmlrectr = [ pkgs.pkg-config ];
     xslt = [ pkgs.pkg-config ];
     yaml12 = with pkgs; [
       cargo
@@ -1053,6 +1054,10 @@ let
       cargo
       rustc
     ];
+    zmij = with pkgs; [
+      cargo
+      rustc
+    ];
     zoomerjoin = with pkgs; [
       cargo
       rustc
@@ -1087,6 +1092,7 @@ let
       openbabel
       zlib
     ];
+    DDIwR = [ pkgs.zlib ];
     DEploid = [ pkgs.zlib ];
     DEploid_utils = [ pkgs.zlib ];
     DGP4LCF = [
@@ -1843,6 +1849,7 @@ let
     writexl = with pkgs; [ zlib ];
     xdvir = [ pkgs.freetype ];
     xml2 = [ pkgs.libxml2 ];
+    xmlrectr = [ pkgs.libxml2 ];
     xslt =
       with pkgs;
       [
