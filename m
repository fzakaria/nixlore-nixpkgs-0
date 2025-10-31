From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/82] rPackages.iscream: fix build and optimize
Date: Fri, 31 Oct 2025 23:06:59 +0000
Message-ID: <457385.patch.ad0a16337834@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/ad0a16337834148ab52fff49e2901745d3e9c12a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add missing build inputs
 - Compile htslib with libdeflate
 - Remove superfluous Rhtslib dependency
---
 pkgs/development/r-modules/default.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index cdff50c76f7d..e944bdba59ae 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -610,6 +610,10 @@ let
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
@@ -1185,6 +1189,11 @@ let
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
@@ -3010,6 +3019,20 @@ let
       '';
     });
 
+    iscream =
+      let
+        # https://huishenlab.github.io/iscream/articles/htslib.html
+        htslib-deflate = pkgs.htslib.overrideAttrs (attrs: {
+          buildInputs = attrs.buildInputs ++ [ pkgs.libdeflate ];
+        });
+      in
+      old.iscream.overrideAttrs (attrs: {
+        # Rhtslib (in LinkingTo) is not needed if we provide a proper htslib
+        propagatedBuildInputs =
+          builtins.filter (el: el != pkgs.rPackages.Rhtslib) attrs.propagatedBuildInputs
+          ++ [ htslib-deflate ];
+      });
+
     torch = old.torch.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
