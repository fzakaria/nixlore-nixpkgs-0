From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hol: kananaskis-14 -> trindemossen-2
Date: Mon, 29 Sep 2025 22:54:15 +0000
Message-ID: <447331.patch.2acf59e113f7@nixpkgs.nixlore.dev>
In-Reply-To: <447331@nixpkgs.nixlore.dev>
References: <447331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447331/commits/2acf59e113f7be05a93639813ddfbcbb5f575c41
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hol/package.nix | 62 +++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
index aa3b75810fec..f14d91f85750 100644
--- a/pkgs/by-name/ho/hol/package.nix
+++ b/pkgs/by-name/ho/hol/package.nix
@@ -6,17 +6,29 @@
   graphviz,
   fontconfig,
   liberation_ttf,
-  experimentalKernel ? true,
+  mlton,
+  experimentalKernel ? false,
 }:
 
 let
   pname = "hol4";
-  vnum = "14";
+  vnum = "2";
 
-  version = "k.${vnum}";
-  longVersion = "kananaskis-${vnum}";
+  version = "t.${vnum}";
+  longVersion = "trindemossen-${vnum}";
   holsubdir = "hol-${longVersion}";
   kernelFlag = if experimentalKernel then "--expk" else "--stdknl";
+  buildSys = stdenv.buildPlatform.system;
+  hostSys = stdenv.hostPlatform.system;
+  # the current version of mlton doesn't support i686-linux
+  # it also fails to build with musl
+  useMlton =
+    buildSys != "i686-linux"
+    && hostSys != "i686-linux"
+    && !stdenv.buildPlatform.isMusl
+    && !stdenv.hostPlatform.isMusl
+    && lib.elem buildSys mlton.meta.platforms
+    && lib.elem hostSys mlton.meta.platforms;
 
   polymlEnableShared =
     with pkgs;
@@ -29,8 +41,8 @@ stdenv.mkDerivation {
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
-    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
+    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/${longVersion}/${holsubdir}.tar.gz";
+    hash = "sha256-Ciy6IaB7LqwKlZOnEw1H1IcVoSL/bfbQxoWPcZD3H3w=";
   };
 
   buildInputs = [
@@ -38,10 +50,12 @@ stdenv.mkDerivation {
     graphviz
     fontconfig
     liberation_ttf
-  ];
+  ]
+  ++ lib.optional useMlton mlton;
 
-  buildCommand = ''
+  enableParallelBuilding = true;
 
+  buildPhase = ''
     mkdir chroot-fontconfig
     cat ${fontconfig.out}/etc/fonts/fonts.conf > chroot-fontconfig/fonts.conf
     sed -e 's@</fontconfig>@@' -i chroot-fontconfig/fonts.conf
@@ -51,33 +65,29 @@ stdenv.mkDerivation {
     export FONTCONFIG_FILE=$(pwd)/chroot-fontconfig/fonts.conf
 
     mkdir -p "$out/src"
-    cd  "$out/src"
 
-    tar -xzf "$src"
-    cd ${holsubdir}
-
-    substituteInPlace tools/Holmake/Holmake_types.sml \
-      --replace "\"/bin/" "\"" \
+    cp -a . "$out/src"
+    cd "$out/src"
 
+    poly < tools/smart-configure.sml
 
-    for f in tools/buildutils.sml help/src-sml/DOT;
-    do
-      substituteInPlace $f --replace "\"/usr/bin/dot\"" "\"${graphviz}/bin/dot\""
-    done
+    jobs=''${enableParallelBuilding:+$NIX_BUILD_CORES}
 
-    #sed -i -e "/compute/,999 d" tools/build-sequence # for testing
+    # Extra theories we want to build
+    echo 'examples/formal-languages/context-free' >> tools/sequences/final-examples
 
-    poly < tools/smart-configure.sml
-
-    bin/build ${kernelFlag}
+    # We run `bin/build` twice to force HOL to generate `.hol/make-deps/*Theory.{sml,sig}.d` files
+    # See https://github.com/HOL-Theorem-Prover/HOL/issues/1670 for more info
+    bin/build ${kernelFlag} -j ''${jobs:-1}
+    bin/build ${kernelFlag} -j ''${jobs:-1}
+  '';
 
+  installPhase = ''
     mkdir -p "$out/bin"
-    ln -st $out/bin  $out/src/${holsubdir}/bin/*
-    # ln -s $out/src/hol4.${version}/bin $out/bin
+    ln -st "$out/bin" "$out"/src/bin/*
   '';
 
   meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "Interactive theorem prover based on Higher-Order Logic";
     longDescription = ''
       HOL4 is the latest version of the HOL interactive proof
@@ -91,7 +101,7 @@ stdenv.mkDerivation {
       implementing combinations of deduction, execution and property
       checking.
     '';
-    homepage = "http://hol.sourceforge.net/";
+    homepage = "https://hol-theorem-prover.org/";
     license = licenses.bsd3;
     platforms = platforms.unix;
     maintainers = with maintainers; [ mudri ];
