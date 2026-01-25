From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mlterm: remove so it seems unrequired preConfigure
Date: Sun, 25 Jan 2026 15:13:44 +0000
Message-ID: <483664.patch.45af2c31e4f7@nixpkgs.nixlore.dev>
In-Reply-To: <483664@nixpkgs.nixlore.dev>
References: <483664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483664/commits/45af2c31e4f79697ba8d5c65d71fc36ff5dd85f4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlterm/package.nix | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
index cb26d752d698..f8418346496a 100644
--- a/pkgs/by-name/ml/mlterm/package.nix
+++ b/pkgs/by-name/ml/mlterm/package.nix
@@ -161,26 +161,6 @@ stdenv.mkDerivation (finalAttrs: {
     uim
   ];
 
-  #bad configure.ac and Makefile.in everywhere
-  preConfigure = ''
-    sed -i -e 's;-L/usr/local/lib -R/usr/local/lib;;g' \
-      main/Makefile.in \
-      tool/mlfc/Makefile.in \
-      tool/mlimgloader/Makefile.in \
-      tool/mlconfig/Makefile.in \
-      uitoolkit/libtype/Makefile.in \
-      uitoolkit/libotl/Makefile.in
-    sed -i -e 's;cd ..srcdir. && rm -f ...lang..gmo.*;;g' \
-      tool/mlconfig/po/Makefile.in.in
-    #utmp and mlterm-fb
-    substituteInPlace configure.in \
-      --replace "-m 2755 -g utmp" " " \
-      --replace "-m 4755 -o root" " "
-    substituteInPlace configure \
-      --replace "-m 2755 -g utmp" " " \
-      --replace "-m 4755 -o root" " "
-  '';
-
   env = {
     NIX_CFLAGS_COMPILE =
       (lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion -Wno-error=incompatible-function-pointer-types ")
