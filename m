From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/62] isabelleComponents: redesign expected package format
Date: Sun, 27 Sep 2026 12:05:03 +0000
Message-ID: <567461.patch.8243bccb1c7c@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/8243bccb1c7c968b47649b7748731f108f6e0a17
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow more easily modifying the components included with isabelle, we
now enforce that all packages in `isabelleComponents` should export a
`settings` attribute, either through passthru or as a build output. This
should contain relevant isabelle files at `${c.settings}/etc` such that
it can be recognised and imported as a component.

This change is made for `isabelleComponents.isabelle-linter`, as an
example implementation. Showing how the settings file could be written,
and what is required. The package is also rewritten, to avoid source
files being present in the output derivation.
---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../isabelle-linter/default.nix               | 46 ++++++++++++++++---
 2 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 441a5da95958..7f0a48d097dd 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -369,7 +369,7 @@ stdenv.mkDerivation (finalAttrs: {
       in
       symlinkJoin {
         name = "isabelle-with-components-${isabelle.version}";
-        paths = [ isabelle ] ++ (map (c: c.override { inherit isabelle; }) components);
+        paths = [ isabelle ];
 
         postBuild = ''
           rm $out/bin/*
@@ -385,7 +385,7 @@ stdenv.mkDerivation (finalAttrs: {
           patchShebangs $out/bin
         ''
         + lib.concatMapStringsSep "\n" (c: ''
-          echo contrib/${c.pname}-${c.version} >> ${base}/etc/components
+          echo ${c.settings} >> ${base}/etc/components
         '') components;
       };
   };
diff --git a/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix b/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix
index a56e6788a416..b80c45fe1c58 100644
--- a/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix
+++ b/pkgs/by-name/is/isabelleComponents/isabelle-linter/default.nix
@@ -3,12 +3,30 @@
   lib,
   fetchFromGitHub,
   isabelle,
+  writableTmpDirAsHomeHook,
+  writeTextFile,
 }:
 
-stdenvNoCC.mkDerivation rec {
+let
+  settings = writeTextFile {
+    name = "linter-settings";
+    text = ''
+      JEDIT_LINTER_HOME="@out@/share/jedit_linter"
+      ISABELLE_LINTER_JAR="@out@/share/java/isabelle_linter.jar"
+      classpath "$ISABELLE_LINTER_JAR"
+      classpath "@out@/share/java/isabelle_linter_plugin.jar"
+    '';
+  };
+in
+stdenvNoCC.mkDerivation {
   pname = "isabelle-linter";
   version = "2025-2-1.0.0";
 
+  outputs = [
+    "out"
+    "settings"
+  ];
+
   src = fetchFromGitHub {
     owner = "isabelle-prover";
     repo = "isabelle-linter";
@@ -22,18 +40,34 @@ stdenvNoCC.mkDerivation rec {
     ./isabelle-linter-command-range.patch
   ];
 
-  nativeBuildInputs = [ isabelle ];
+  nativeBuildInputs = [
+    isabelle
+    writableTmpDirAsHomeHook
+  ];
 
   buildPhase = ''
-    export HOME=$TMP
+    runHook preBuild
+
     isabelle components -u $(pwd)
     isabelle scala_build
+
+    runHook postBuild
   '';
 
   installPhase = ''
-    dir=$out/Isabelle${isabelle.version}/contrib/${pname}-${version}
-    mkdir -p $dir
-    cp -r * $dir/
+    runHook preInstall
+
+    mkdir -p $out/share/jedit_linter $out/share/java
+    cp -r jedit_linter/jedit_linter_plugin $out/share/jedit_linter
+    install -m644 jedit_linter/Linter.thy $out/share/jedit_linter
+    install -Dm644 linter_base/lib/classes/isabelle_linter.jar jedit_linter/lib/classes/isabelle_linter_plugin.jar $out/share/java
+
+    mkdir -p $settings/etc
+    install -m644 linter_base/etc/options $settings/etc
+    tail -n +2 jedit_linter/etc/options >> $settings/etc/options
+    substitute ${settings} $settings/etc/settings --replace-fail '@out@' "$out"
+
+    runHook postInstall
   '';
 
   passthru.tests = {
