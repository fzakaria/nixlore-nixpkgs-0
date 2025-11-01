From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.otelsdk: fix build
Date: Sat, 01 Nov 2025 23:44:53 +0000
Message-ID: <457667.patch.b6df4a8e3c5b@nixpkgs.nixlore.dev>
In-Reply-To: <457667@nixpkgs.nixlore.dev>
References: <457667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457667/commits/b6df4a8e3c5b5ee04c98865da58fc1b4317caff7
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..55ddeadb5bf0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -610,6 +610,11 @@ let
       geos
       gdal
     ];
+    otelsdk = with pkgs; [
+      cmake
+      which
+      curl.dev
+    ];
     rsbml = [ pkgs.pkg-config ];
     rvg = [ pkgs.libpng.dev ];
     MAGEE = [
@@ -1150,6 +1155,10 @@ let
     mwaved = [ pkgs.pkg-config ];
     odbc = [ pkgs.pkg-config ];
     openssl = [ pkgs.pkg-config ];
+    otelsdk = with pkgs; [
+      protobuf
+      zlib.dev
+    ];
     pdftools = [ pkgs.pkg-config ];
     qckitfastq = [ pkgs.zlib.dev ];
     raer = with pkgs; [
@@ -2007,6 +2016,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    otelsdk = old.otelsdk.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     RcppArmadillo = old.RcppArmadillo.overrideAttrs (attrs: {
       patchPhase = "patchShebangs configure";
     });
