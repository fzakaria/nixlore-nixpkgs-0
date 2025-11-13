From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.iscream: fix build and optimize
Date: Thu, 13 Nov 2025 21:23:27 +0000
Message-ID: <461375.patch.9ddb016350b2@nixpkgs.nixlore.dev>
In-Reply-To: <461375@nixpkgs.nixlore.dev>
References: <461375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461375/commits/9ddb016350b22a7f40c4431136f01295326f6307
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add missing build inputs
 - Compile htslib with libdeflate
 - Remove superfluous Rhtslib dependency
---
 pkgs/development/r-modules/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0152970898e..d9ed45d7b7fe 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -609,6 +609,10 @@ let
       libpng.dev
     ];
     iBMQ = [ pkgs.gsl ];
+    iscream = with pkgs; [
+      pkg-config
+      which
+    ];
     jack = [ pkgs.pkg-config ];
     JavaGD = [ pkgs.jdk ];
     jpeg = [ pkgs.libjpeg.dev ];
@@ -1179,6 +1183,11 @@ let
     chebpol = [ pkgs.pkg-config ];
     baseline = [ pkgs.lapack ];
     eds = [ pkgs.zlib.dev ];
+    iscream = with pkgs; [
+      bzip2.dev
+      xz.dev
+      zlib.dev
+    ];
     pgenlibr = [ pkgs.zlib.dev ];
     fftw = [ pkgs.pkg-config ];
     gdtools = [ pkgs.pkg-config ];
@@ -3004,6 +3013,18 @@ let
       '';
     });
 
+    iscream = let
+      # https://huishenlab.github.io/iscream/articles/htslib.html
+      htslib-deflate = pkgs.htslib.overrideAttrs (attrs: {
+        buildInputs = attrs.buildInputs ++ [ pkgs.libdeflate ];
+      });
+    in
+    old.iscream.overrideAttrs (attrs: {
+      # Rhtslib (in LinkingTo) is not needed if we provide a proper htslib
+      propagatedBuildInputs = builtins.filter (el: el != pkgs.rPackages.Rhtslib ) attrs.propagatedBuildInputs ++ [ htslib-deflate];
+    });
+
+
     torch = old.torch.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
