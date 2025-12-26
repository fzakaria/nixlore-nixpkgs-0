From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] isabelle: 2025 -> 2025-1
Date: Fri, 26 Dec 2025 01:45:21 +0000
Message-ID: <474227.patch.7a1cfb02ef15@nixpkgs.nixlore.dev>
In-Reply-To: <474227@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227/commits/7a1cfb02ef1520bbbcb5ec01116bb0f9560cfdc4
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix | 54 ++++++++++++++++++++++------
 pkgs/top-level/all-packages.nix      | 15 --------
 2 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index f61abb5378b2..5099b41ca5ab 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -3,9 +3,10 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  gcc14Stdenv,
   coreutils,
   net-tools,
-  java,
+  openjdk21,
   scala_3,
   polyml,
   verit,
@@ -21,13 +22,43 @@
 }:
 
 let
-  vampire' = vampire.overrideAttrs (_: {
+  java = openjdk21;
+
+  # There have been issues with proofs failing on NixOS in the past,
+  # so we pin polyml to the exact commit that upstream isabelle uses
+  polyml' = polyml.overrideAttrs {
+    pname = "polyml-for-isabelle";
+    version = "2025-1";
+
+    src = fetchFromGitHub {
+      owner = "polyml";
+      repo = "polyml";
+      rev = "ccd3e3717f7238b9b5d295fea4b5426182dfc0b6";
+      hash = "sha256-wYW8aSvXzhW3hCDeorkD59j+1S6smzsFXHuPYeqo7z8=";
+    };
+
+    configureFlags = [
+      "--enable-intinf-as-int"
+      "--with-gmp"
+      "--disable-shared"
+    ];
+    buildFlags = [ "compiler" ];
+  };
+
+  # Isabelle uses a branch of vampire that is not in the normal release line
+  # that adds support for higher order goals
+  vampire' = (vampire.override { stdenv = gcc14Stdenv; }).overrideAttrs (_: {
+    pname = "vampire-for-isabelle";
+    version = "4.8";
+
     src = fetchFromGitHub {
       owner = "vprover";
       repo = "vampire";
       tag = "v4.8HO4Sledgahammer";
       hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
     };
+
+    cmakeFlags = [ (lib.cmakeFeature "CMAKE_BUILD_HOL" "On") ];
   });
 
   sha1 = stdenv.mkDerivation {
@@ -56,7 +87,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
-  version = "2025";
+  version = "2025-1";
 
   dirname = "Isabelle${finalAttrs.version}";
 
@@ -64,23 +95,23 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_macos.tar.gz";
-        hash = "sha256-6ldUwiiFf12dOuJU7JgUeX8kU+opDfILL23LLvDi5/g=";
+        hash = "sha256-WKlrsXP6oZHy6NTaaQYpddtgE2QGhBZ4uKai61dtQ14=";
       }
     else if stdenv.hostPlatform.isx86 then
       fetchurl {
         url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_linux.tar.gz";
-        hash = "sha256-PR1m3jcYI/4xqormZjj3NXW6wkTwCzGu4dy2LzgUfFY=";
+        hash = "sha256-0SA28X3fIKMV3wZtlJvBxq9MZkI6GevVuSNzgqJ4xQU=";
       }
     else
       fetchurl {
         url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_linux_arm.tar.gz";
-        hash = "sha256-p/Hp+7J5gJy5s6BVD5Ma1Mu2OS53I8BS7gKSOYYB0PE=";
+        hash = "sha256-BUhdK8qhdV2Den+4bbdd9T6MD/BtGpxp+1Axj21NxrI=";
       };
 
   nativeBuildInputs = [ java ];
 
   buildInputs = [
-    polyml
+    polyml'
     verit
     vampire'
     eprover-ho
@@ -102,6 +133,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs lib/Tools/ bin/
 
+    substituteInPlace src/Pure/ML/ml_settings.scala \
+      --replace-fail 'polyml_home + Path.basic(ml_platform)' 'Path.explode("${polyml'}/bin")'
+
     cat >contrib/verit-*/etc/settings <<EOF
       ISABELLE_VERIT=${verit}/bin/veriT
     EOF
@@ -119,9 +153,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     cat >contrib/polyml-*/etc/settings <<EOF
       ML_SYSTEM_64=true
-      ML_SYSTEM=${polyml.name}
+      ML_SYSTEM=${polyml'.name}
       ML_PLATFORM=${stdenv.system}
-      ML_HOME=${polyml}/bin
       ML_OPTIONS="--minheap 1000"
       POLYML_HOME="\$COMPONENT"
       ML_SOURCES="\$POLYML_HOME/src"
@@ -192,11 +225,12 @@ stdenv.mkDerivation (finalAttrs: {
       ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
     done
     echo "Building isabelle setup"
-    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/lib/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/lib/scala3-compiler_3-${scala_3.version}.jar" "''${ARGS[@]}"
+    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/lib/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/lib/scala3-compiler_3-${scala_3.version}.jar:./contrib/flatlaf-3.6.2/lib/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
     jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
     rm -rf "$TARGET_DIR/isabelle"
 
     echo "Building HOL heap"
+    ln -s ${polyml'}/bin ./contrib/polyml-*/
     bin/isabelle build -v -o system_heaps -b HOL
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f94bfe8a0a49..5e06db08256f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13209,21 +13209,6 @@ with pkgs;
 
   inherit (ocamlPackages) hol_light;
 
-  isabelle = callPackage ../by-name/is/isabelle/package.nix {
-    polyml = polyml.overrideAttrs {
-      pname = "polyml-for-isabelle";
-      version = "2025";
-      __intentionallyOverridingVersion = true; # avoid a warning, no src override
-      configureFlags = [
-        "--enable-intinf-as-int"
-        "--with-gmp"
-        "--disable-shared"
-      ];
-      buildFlags = [ "compiler" ];
-    };
-
-    java = openjdk21;
-  };
   isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
 
   lean3 = lean;
