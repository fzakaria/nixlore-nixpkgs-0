From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] rPackages.{arity,churon,cidian,coinclp,datasetjson}: fix build
Date: Tue, 20 Oct 2026 12:02:55 +0000
Message-ID: <576371.patch.17b719231378@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/17b7192313789421074d71bc8ebbfcd1add67688
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6faaf3328a4c..62735436ac30 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -611,6 +611,10 @@ let
       cargo
       rustc
     ];
+    arity = with pkgs; [
+      cargo
+      rustc
+    ];
     arrow =
       with pkgs;
       [
@@ -659,6 +663,14 @@ let
       rustc
     ];
     chebpol = [ pkgs.pkg-config ];
+    churon = with pkgs; [
+      cargo
+      rustc
+    ];
+    cidian = with pkgs; [
+      cargo
+      rustc
+    ];
     ciflyr = with pkgs; [
       cargo
       rustc
@@ -668,6 +680,7 @@ let
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.pkg-config ];
     coga = [ pkgs.gsl ]; # for gsl-config
+    coinclp = [ pkgs.pkg-config ];
     cpp11bigwig = [ pkgs.curl ]; # for curl-config
     crc32c = [
       pkgs.which
@@ -1412,6 +1425,7 @@ let
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.zeromq ];
     cmtkr = [ pkgs.zlib ];
+    coinclp = [ pkgs.clp ];
     cpp11bigwig = [ pkgs.zlib ];
     cpp11qpdf = with pkgs; [
       libjpeg
@@ -1432,6 +1446,7 @@ let
       ]
       ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp
     );
+    datasetjson = [ pkgs.zlib ];
     deepSNV = with pkgs; [
       xz
       bzip2
