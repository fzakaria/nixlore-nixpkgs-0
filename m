From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kermit: cleanup
Date: Sun, 29 Mar 2026 05:20:16 +0000
Message-ID: <504607.patch.ac6b7b322f2d@nixpkgs.nixlore.dev>
In-Reply-To: <504607@nixpkgs.nixlore.dev>
References: <504607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504607/commits/ac6b7b322f2db85e61830232d6e82c22884c1110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kermit/package.nix | 52 +++++++++++++++++-------------
 1 file changed, 30 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ke/kermit/package.nix b/pkgs/by-name/ke/kermit/package.nix
index 2a3999f4848a..90d1e77aa14b 100644
--- a/pkgs/by-name/ke/kermit/package.nix
+++ b/pkgs/by-name/ke/kermit/package.nix
@@ -1,51 +1,59 @@
 {
-  lib,
-  stdenv,
   fetchurl,
-  ncurses,
+  lib,
   libxcrypt,
+  ncurses,
+  stdenv,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kermit";
   version = "9.0.302";
 
   src = fetchurl {
-    url = "ftp://ftp.kermitproject.org/kermit/archives/cku302.tar.gz";
-    sha256 = "0487mh6s99ijqf1pfmbm302pa5i4pzmm8s439hdl1ffs5g8jqpqd";
+    url = "ftp://ftp.kermitproject.org/kermit/archives/cku${lib.versions.patch finalAttrs.version}.tar.gz";
+    hash = "sha256-DV8s0SvauUAbTINoVOu/JBZ1BRh1VXeDwzKmpA2sBxE=";
   };
 
+  sourceRoot = ".";
+
+  strictDeps = true;
+
   buildInputs = [
-    ncurses
     libxcrypt
+    ncurses
   ];
 
-  unpackPhase = ''
-    mkdir -p src
-    pushd src
-    tar xvzf $src
-  '';
-
   postPatch = ''
     sed -i -e 's@-I/usr/include/ncurses@@' \
       -e 's@/usr/local@'"$out"@ makefile
   '';
 
-  buildPhase = "make -f makefile linux KFLAGS='-D_IO_file_flags -std=gnu89' LNKFLAGS='-lcrypt -lresolv'";
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
 
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/man/man1
-    make -f makefile install
+  buildPhase = ''
+    runHook preBuild
+    make linux KFLAGS='-D_IO_file_flags -std=gnu89' LNKFLAGS='-lcrypt -lresolv'
+    runHook postBuild
   '';
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
+  preInstall = ''
+    mkdir --parents $out/{bin,man/man1}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
-    homepage = "https://www.kermitproject.org/ck90.html";
+    changelog = "https://www.kermitproject.org/ckupdates.html#ck${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }";
     description = "Portable Scriptable Network and Serial Communication Software";
+    homepage = "https://www.kermitproject.org/ck90.html";
     license = lib.licenses.bsd3;
+    mainProgram = "kermit";
     maintainers = with lib.maintainers; [ pSub ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
