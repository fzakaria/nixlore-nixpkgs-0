From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/62] isabelleComponents.polyml: init
Date: Sun, 27 Sep 2026 12:05:05 +0000
Message-ID: <567461.patch.363714438cba@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/363714438cba3b2b4f9ae0202fca0ec428fbccd1
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 42 +++----------------
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/polyml/default.nix  | 40 ++++++++++++++++++
 3 files changed, 46 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/polyml/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index b664a1164db2..85d8d3be0030 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -8,7 +8,6 @@
   net-tools,
   openjdk21,
   scala_3,
-  polyml,
   verit,
   eprover-ho,
   cvc5,
@@ -39,27 +38,6 @@ let
 
   platform = platforms."${stdenv.hostPlatform.system}";
 
-  # There have been issues with proofs failing on NixOS in the past,
-  # so we pin polyml to the exact commit that upstream isabelle uses
-  polyml' = polyml.overrideAttrs {
-    pname = "polyml-for-isabelle";
-    version = "2025-1";
-
-    src = fetchFromGitHub {
-      owner = "polyml";
-      repo = "polyml";
-      rev = "ccd3e3717f7238b9b5d295fea4b5426182dfc0b6";
-      hash = "sha256-wYW8aSvXzhW3hCDeorkD59j+1S6smzsFXHuPYeqo7z8=";
-    };
-
-    configureFlags = [
-      "--enable-intinf-as-int"
-      "--with-gmp"
-      "--disable-shared"
-    ];
-    buildFlags = [ "compiler" ];
-  };
-
   sha1 = stdenv.mkDerivation {
     pname = "isabelle-sha1";
     version = "2024";
@@ -138,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    polyml'
+    isabelleComponents.polyml
     verit
     isabelleComponents.vampire
     eprover-ho
@@ -171,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs lib/Tools/ bin/
 
     substituteInPlace src/Pure/ML/ml_settings.scala \
-      --replace-fail 'polyml_home + Path.basic(ml_platform)' 'Path.explode("${polyml'}/bin")'
+      --replace-fail 'polyml_home + Path.basic(ml_platform)' 'Path.explode("${isabelleComponents.polyml}/bin")'
 
     cat >contrib/verit-*/etc/settings <<EOF
       ISABELLE_VERIT=${verit}/bin/veriT
@@ -193,15 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
       ISABELLE_CSDP=${csdp}/bin/csdp
     EOF
 
-    cat >contrib/polyml-*/etc/settings <<EOF
-      ML_SYSTEM_64=true
-      ML_SYSTEM=${polyml'.name}
-      ML_PLATFORM=${stdenv.system}
-      ML_OPTIONS="--minheap 1000"
-      POLYML_HOME="\$COMPONENT"
-      ML_SOURCES="\$POLYML_HOME/src"
-    EOF
-
     cat >contrib/jdk*/etc/settings <<EOF
       ISABELLE_JAVA_PLATFORM=${stdenv.system}
       ISABELLE_JDK_HOME=${java}
@@ -209,16 +178,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
-    for comp in contrib/jdk* contrib/polyml-* contrib/verit-* \
+    for comp in contrib/jdk* contrib/verit-* \
                 contrib/e-* contrib/cvc5-* contrib/csdp-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
     rm -rf contrib/*/src
 
     substituteInPlace etc/components \
+      --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}'
 
-    rm -rf contrib/vampire-4.8
+    rm -rf contrib/polyml-5.9.2-2 contrib/vampire-4.8
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -284,7 +254,6 @@ stdenv.mkDerivation (finalAttrs: {
     bin/isabelle scala_build
 
     echo "Building HOL heap"
-    ln -s ${polyml'}/bin ./contrib/polyml-*/
     bin/isabelle build -v -o system_heaps -b HOL
 
     runHook postBuild
@@ -323,7 +292,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
-    polyml = polyml';
     cvc5 = cvc5';
     sha1 = sha1;
     withComponents =
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 90319424f402..544dd5e302f8 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -2,5 +2,6 @@
 
 lib.makeScope newScope (self: {
   isabelle-linter = self.callPackage ./isabelle-linter { };
+  polyml = self.callPackage ./polyml { };
   vampire = self.callPackage ./vampire { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/polyml/default.nix b/pkgs/by-name/is/isabelleComponents/polyml/default.nix
new file mode 100644
index 000000000000..e276571ae4b7
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/polyml/default.nix
@@ -0,0 +1,40 @@
+{
+  pkgs,
+  stdenv,
+  fetchpatch2,
+  writeTextFile,
+  lib,
+}:
+
+# There have been issues with proofs failing on NixOS in the past,
+# so we pin polyml to the exact commit that upstream isabelle uses
+# For the current release, this is 5.9.2, same as nixpkgs
+pkgs.polyml.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    # Derived from https://github.com/polyml/polyml/compare/v5.9.2...fixes-5.9.2
+    patches = [
+      # Fix an extra problem with right shifting negative numbers
+      (fetchpatch2 {
+        url = "https://github.com/polyml/polyml/commit/64eb08b0a4bcb20d39167550034f30d05a61f121.patch?full_index=1";
+        hash = "sha256-Xn7Mud67DXikSwSgezXLAt95QeotXrURdY4N+aF/2m4=";
+      })
+    ];
+
+    configureFlags = lib.remove "--enable-shared" prevAttrs.configureFlags ++ [
+      "--enable-intinf-as-int"
+      "--disable-shared"
+    ];
+
+    passthru.settings = writeTextFile {
+      name = "polyml-settings";
+      text = ''
+        ML_SYSTEM_64=${lib.boolToString stdenv.hostPlatform.is64bit}
+        ML_SYSTEM=${finalAttrs.finalPackage.name}
+        ML_PLATFORM=${stdenv.hostPlatform.system}
+        ML_OPTIONS="--minheap 1000"
+        POLYML_HOME=${finalAttrs.finalPackage}
+      '';
+      destination = "/etc/settings";
+    };
+  }
+)
