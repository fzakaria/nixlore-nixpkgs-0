From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hol: k.14 -> 4-trindemossen-2
Date: Mon, 13 Apr 2026 13:36:46 +0000
Message-ID: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
In-Reply-To: <509573@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573/commits/9c0d1fcda1fbe9442fe32b8698301b71c8f5c6fc
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: ygy <40046418+2403772980ygy@users.noreply.github.com>
Co-Authored-By: someplaceguy <someplaceguy@wizy.org>
Co-Authored-By: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ho/hol/package.nix | 81 +++++++++++++++++++--------------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
index 4b2597f2d1f6..28dc8418fe31 100644
--- a/pkgs/by-name/ho/hol/package.nix
+++ b/pkgs/by-name/ho/hol/package.nix
@@ -2,29 +2,37 @@
   lib,
   stdenv,
   polyml,
-  fetchurl,
+  fetchFromGitHub,
   graphviz,
   fontconfig,
   liberation_ttf,
-  experimentalKernel ? true,
+  mlton,
+  experimentalKernel ? false,
 }:
 
 let
-  pname = "hol4";
-  vnum = "14";
-
-  version = "k.${vnum}";
-  longVersion = "kananaskis-${vnum}";
-  holsubdir = "hol-${longVersion}";
+  versionBase = "trindemossen-2";
   kernelFlag = if experimentalKernel then "--expk" else "--stdknl";
+  # the current version of mlton doesn't support i686-linux
+  # it also fails to build with musl
+  useMlton =
+    stdenv.buildPlatform.system != "i686-linux"
+    && stdenv.hostPlatform.system != "i686-linux"
+    && !stdenv.buildPlatform.isMusl
+    && !stdenv.hostPlatform.isMusl
+    && lib.elem stdenv.buildPlatform.system mlton.meta.platforms
+    && lib.elem stdenv.hostPlatform.system mlton.meta.platforms;
 in
 
 stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
-    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
+  pname = "hol";
+  version = "4-${versionBase}";
+
+  src = fetchFromGitHub {
+    owner = "HOL-Theorem-Prover";
+    repo = "HOL";
+    tag = versionBase;
+    hash = "sha256-esgqSlQ4M2DLNu02aALetuPJYsV/1RSEv65tEeVNno0=";
   };
 
   buildInputs = [
@@ -32,10 +40,17 @@ stdenv.mkDerivation {
     graphviz
     fontconfig
     liberation_ttf
-  ];
+  ]
+  ++ lib.optional useMlton mlton;
 
-  buildCommand = ''
+  enableParallelBuilding = true;
 
+  postPatch = ''
+    substituteInPlace tools/editor-modes/emacs/hol-mode.src \
+      --replace-fail "/tools/yasnippets" "/tools/editor-modes/emacs/yasnippets"
+  '';
+
+  configurePhase = ''
     mkdir chroot-fontconfig
     cat ${fontconfig.out}/etc/fonts/fonts.conf > chroot-fontconfig/fonts.conf
     sed -e 's@</fontconfig>@@' -i chroot-fontconfig/fonts.conf
@@ -43,31 +58,31 @@ stdenv.mkDerivation {
     echo "</fontconfig>" >> chroot-fontconfig/fonts.conf
 
     export FONTCONFIG_FILE=$(pwd)/chroot-fontconfig/fonts.conf
+  '';
 
-    mkdir -p "$out/src"
-    cd  "$out/src"
-
-    tar -xzf "$src"
-    cd ${holsubdir}
-
-    substituteInPlace tools/Holmake/Holmake_types.sml \
-      --replace "\"/bin/" "\"" \
-
+  installPhase = ''
+    mkdir -p "$out/share/hol"
 
-    for f in tools/buildutils.sml help/src-sml/DOT;
-    do
-      substituteInPlace $f --replace "\"/usr/bin/dot\"" "\"${graphviz}/bin/dot\""
-    done
+    cp -a . "$out/share/hol"
+    cd "$out/share/hol"
 
-    #sed -i -e "/compute/,999 d" tools/build-sequence # for testing
+    rm -rf chroot-fontconfig .github .gitignore .gitattributes developers \
+           examples/dev/sw examples/muddy/MuddyC/buddy/doc/{buddy,bddnotes}.ps \
+           examples/pgcl Manual
+    find . -type f -name ".gitignore" -print0 | xargs -0 rm
 
     poly < tools/smart-configure.sml
 
-    bin/build ${kernelFlag}
+    # Extra theories we want to build
+    echo 'examples/formal-languages/context-free' >> tools/sequences/final-examples
+
+    # We run `bin/build` twice to force HOL to generate `.hol/make-deps/*Theory.{sml,sig}.d` files
+    # See https://github.com/HOL-Theorem-Prover/HOL/issues/1670 for more info
+    bin/build ${kernelFlag} -j $NIX_BUILD_CORES
+    bin/build ${kernelFlag} -j $NIX_BUILD_CORES
 
     mkdir -p "$out/bin"
-    ln -st $out/bin  $out/src/${holsubdir}/bin/*
-    # ln -s $out/src/hol4.${version}/bin $out/bin
+    ln -st "$out/bin" "$out"/share/hol/bin/*
   '';
 
   meta = {
@@ -84,7 +99,7 @@ stdenv.mkDerivation {
       implementing combinations of deduction, execution and property
       checking.
     '';
-    homepage = "http://hol.sourceforge.net/";
+    homepage = "https://hol-theorem-prover.org/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mudri ];
