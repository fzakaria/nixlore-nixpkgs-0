From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] isabelle: cleanup and use hooks
Date: Wed, 28 Oct 2026 10:17:04 +0000
Message-ID: <579996.patch.24384cdf23d2@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996/commits/24384cdf23d2d028a55dcb26437d69ae2ea031ab
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../isabelle/components/isabelle-linter.nix   |   2 +-
 pkgs/by-name/is/isabelle/package.nix          | 140 ++++++++++--------
 2 files changed, 79 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
index a56e6788a416..3941a0d78033 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   installPhase = ''
-    dir=$out/Isabelle${isabelle.version}/contrib/${pname}-${version}
+    dir=$out/share/Isabelle${isabelle.version}/contrib/${pname}-${version}
     mkdir -p $dir
     cp -r * $dir/
   '';
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 112dbfc00805..086a72328e23 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -21,15 +21,26 @@
   perl,
   procps,
   makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
   isabelle-components,
   symlinkJoin,
   fetchhg,
   electron,
+  writableTmpDirAsHomeHook,
 }:
 
 let
   java = openjdk21;
 
+  platforms = {
+    x86_64-linux = "x86_64-linux";
+    aarch64-linux = "arm64-linux";
+    aarch64-darwin = "arm64-darwin";
+  };
+
+  platform = platforms."${stdenv.hostPlatform.system}";
+
   # There have been issues with proofs failing on NixOS in the past,
   # so we pin polyml to the exact commit that upstream isabelle uses
   polyml' = polyml.overrideAttrs {
@@ -149,7 +160,14 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-ZQqWabSgh2da+zQpTYLe0vBwTUfVgN2e1FzdyfF2S90=";
       };
 
-  nativeBuildInputs = [ java ];
+  nativeBuildInputs = [
+    java
+    copyDesktopItems
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
 
   buildInputs = [
     polyml'
@@ -245,24 +263,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -r heaps
   ''
-  + lib.optionalString (stdenv.hostPlatform.system == "x86_64-darwin") ''
-    substituteInPlace lib/scripts/isabelle-platform \
-      --replace-fail 'ISABELLE_APPLE_PLATFORM64=arm64-darwin' ""
-  ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    arch=${
-      if stdenv.hostPlatform.system == "aarch64-linux" then "arm64-linux" else stdenv.hostPlatform.system
-    }
-    for f in contrib/*/$arch/{z3,nunchaku,SPASS,zipperposition}; do
+    for f in contrib/*/${platform}/{z3,nunchaku,SPASS,zipperposition}; do
       patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"${lib.optionalString stdenv.hostPlatform.isAarch64 " || true"}
     done
-    patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/$arch/bash_process
+    patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
 
     ln -sf ${electron}/bin/electron contrib/vscodium-*/*/electron
     rm contrib/vscodium-*/*/*.so{,.*}
     rm contrib/vscodium-*/*/chrome*
 
-    for d in contrib/kodkodi-*/jni/$arch; do
+    for d in contrib/kodkodi-*/jni/${platform}; do
       patchelf --set-rpath "${
         lib.concatStringsSep ":" [
           "${java}/lib/openjdk/lib/server"
@@ -272,11 +283,12 @@ stdenv.mkDerivation (finalAttrs: {
     done
   ''
   + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
-    patchelf --set-rpath "${lib.getLib stdenv.cc.cc}/lib" contrib/z3-*/$arch/z3
+    patchelf --set-rpath "${lib.getLib stdenv.cc.cc}/lib" contrib/z3-*/${platform}/z3
   '';
 
   buildPhase = ''
-    export HOME=$TMP # The build fails if home is not set
+    runHook preBuild
+
     setup_name=$(basename contrib/isabelle_setup*)
 
     # Stop Isabelle trying to use `/tmp`.
@@ -300,68 +312,48 @@ stdenv.mkDerivation (finalAttrs: {
     jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
     rm -rf "$TARGET_DIR/isabelle"
 
+    bin/isabelle scala_build
+
     echo "Building HOL heap"
     ln -s ${polyml'}/bin ./contrib/polyml-*/
     bin/isabelle build -v -o system_heaps -b HOL
+
+    runHook postBuild
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv $TMP/$dirname $out
-    cd $out/$dirname
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+    mv $TMP/$dirname $out/share
+    cd $out/share/$dirname
     bin/isabelle install $out/bin
 
     # icon
     mkdir -p "$out/share/icons/hicolor/isabelle/apps"
-    cp "$out/Isabelle${finalAttrs.version}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
+    cp "$out/share/Isabelle${finalAttrs.version}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
 
-    # desktop item
-    mkdir -p "$out/share"
-    cp -r "${finalAttrs.desktopItem}/share/applications" "$out/share/applications"
+    runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "isabelle";
-    exec = "isabelle jedit";
-    icon = "isabelle";
-    desktopName = "Isabelle";
-    comment = finalAttrs.meta.description;
-    categories = [
-      "Education"
-      "Science"
-      "Math"
-    ];
-  };
-
-  meta = {
-    description = "Generic proof assistant";
-    longDescription = ''
-      Isabelle is a generic proof assistant.  It allows mathematical formulas
-      to be expressed in a formal language and provides tools for proving those
-      formulas in a logical calculus.
-    '';
-    homepage = "https://isabelle.in.tum.de/";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode # source bundles binary dependencies
-    ];
-    license = lib.licenses.bsd3;
-    maintainers = [
-      lib.maintainers.jvanbruegge
-      lib.maintainers.sempiternal-aurora
-    ];
-    # need to compile the heaps for host on build
-    # which requires us to use the host polyml toolchain
-    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "isabelle";
+      exec = "isabelle jedit";
+      icon = "isabelle";
+      desktopName = "Isabelle";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Education"
+        "Science"
+        "Math"
+      ];
+    })
+  ];
 
   passthru = {
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
+    inherit platform;
     vampire = vampire';
     polyml = polyml';
     cvc5 = cvc5';
@@ -370,7 +362,7 @@ stdenv.mkDerivation (finalAttrs: {
       f:
       let
         isabelle = finalAttrs.finalPackage;
-        base = "$out/${isabelle.dirname}";
+        base = "$out/share/${isabelle.dirname}";
         components = f isabelle-components;
       in
       symlinkJoin {
@@ -382,9 +374,9 @@ stdenv.mkDerivation (finalAttrs: {
 
           cd ${base}
           rm bin/*
-          cp ${isabelle}/${isabelle.dirname}/bin/* bin/
+          cp ${isabelle}/share/${isabelle.dirname}/bin/* bin/
           rm etc/components
-          cat ${isabelle}/${isabelle.dirname}/etc/components > etc/components
+          cat ${isabelle}/share/${isabelle.dirname}/etc/components > etc/components
 
           export HOME=$TMP
           bin/isabelle install $out/bin
@@ -395,4 +387,28 @@ stdenv.mkDerivation (finalAttrs: {
         '') components;
       };
   };
+
+  meta = {
+    description = "Generic proof assistant";
+    longDescription = ''
+      Isabelle is a generic proof assistant.  It allows mathematical formulas
+      to be expressed in a formal language and provides tools for proving those
+      formulas in a logical calculus.
+    '';
+    homepage = "https://isabelle.in.tum.de/";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # source bundles binary dependencies
+      binaryBytecode # contains many jars
+    ];
+    license = lib.licenses.bsd3;
+    maintainers = [
+      lib.maintainers.jvanbruegge
+      lib.maintainers.sempiternal-aurora
+    ];
+    # need to compile the heaps for host on build
+    # which requires us to use the host polyml toolchain
+    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+    platforms = lib.attrNames platforms;
+  };
 })
