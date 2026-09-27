From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/62] isabelleComponents.naproche: init at 20251110
Date: Sun, 27 Sep 2026 12:05:54 +0000
Message-ID: <567461.patch.b0a07464160b@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/b0a07464160b7d7331a65c9e79cd868aa84a0eb1
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../is/isabelleComponents/binary/default.nix  |  4 +-
 .../is/isabelleComponents/components.nix      |  3 +
 .../isabelleComponents/naproche/default.nix   | 94 +++++++++++++++++++
 3 files changed, 100 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/naproche/default.nix

diff --git a/pkgs/by-name/is/isabelleComponents/binary/default.nix b/pkgs/by-name/is/isabelleComponents/binary/default.nix
index de1beb0ef853..95edd0db9fe1 100644
--- a/pkgs/by-name/is/isabelleComponents/binary/default.nix
+++ b/pkgs/by-name/is/isabelleComponents/binary/default.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.stack
     isabelleComponents.xz-java
     isabelleComponents.zstd-jni
+    isabelleComponents.naproche
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -160,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/minisat-2.2.1-2' '${isabelleComponents.minisat.settings}' \
       --replace-fail 'contrib/mlton-20241230-1' '${isabelleComponents.mlton.settings}' \
       --replace-fail 'contrib/pdfjs-5.4.394' '${isabelleComponents.pdfjs.settings}' \
+      --replace-fail 'contrib/naproche-20251110' '${isabelleComponents.naproche.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/prismjs-1.30.0' '${isabelleComponents.prismjs.settings}' \
@@ -193,7 +195,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
            contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
            contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0 contrib/stack-2.15.7 \
-           contrib/xz-java-1.10 contrib/zstd-jni-1.5.7-6
+           contrib/xz-java-1.10 contrib/zstd-jni-1.5.7-6 contrib/naproche-20251110
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 98235e2f45ec..dc4d60f2a276 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -52,6 +52,8 @@ lib.makeScope newScope (self: {
       cp.vampire
       cp.verit
       cp.zipperposition
+      # Needs to be below vampire and spass to allow it to detect them
+      cp.naproche
     ]
     ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform cp.z3) [
       cp.z3
@@ -103,6 +105,7 @@ lib.makeScope newScope (self: {
   llncs = self.callPackage ./llncs { };
   minisat = self.callPackage ./minisat { };
   mlton = self.callPackage ./mlton { };
+  naproche = self.callPackage ./naproche { };
   nunchaku = self.callPackage ./nunchaku { };
   opam = self.callPackage ./opam { };
   pdfjs = self.callPackage ./pdfjs { };
diff --git a/pkgs/by-name/is/isabelleComponents/naproche/default.nix b/pkgs/by-name/is/isabelleComponents/naproche/default.nix
new file mode 100644
index 000000000000..9d8dceedbc2f
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/naproche/default.nix
@@ -0,0 +1,94 @@
+{
+  stdenvNoCC,
+  writableTmpDirAsHomeHook,
+  isabelleWithJars,
+  lib,
+  writeTextFile,
+  pkgs,
+  isabelle,
+  runCommand,
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    settings = writeTextFile {
+      name = "naproche-settings";
+      text = ''
+        NAPROCHE_HOME="@out@/share/naproche"
+        ISABELLE_NAPROCHE="$NAPROCHE_HOME/Isabelle"
+        init_component "$ISABELLE_NAPROCHE/Admin"
+        NAPROCHE_EXE="${lib.getExe' pkgs.naproche ".Naproche-wrapped"}"
+        ISABELLE_DOCS_EXAMPLES="$ISABELLE_DOCS_EXAMPLES:\$ISABELLE_NAPROCHE/Intro.thy"
+        NAPROCHE_EPROVER="$E_HOME/eprover"
+        NAPROCHE_SPASS="$SPASS_HOME/SPASS"
+        NAPROCHE_VAMPIRE="$VAMPIRE_HOME/vampire"
+        NAPROCHE_MATH="$NAPROCHE_HOME/math"
+        NAPROCHE_ARCHIVE="$NAPROCHE_MATH/archive"
+        NAPROCHE_FORMALIZATIONS="$(platform_path "$NAPROCHE_MATH")"
+        NAPROCHE_MATHHUB="$(platform_path "$NAPROCHE_ARCHIVE")"
+        classpath "$ISABELLE_NAPROCHE/naproche.jar"
+      '';
+    };
+  in
+  {
+    inherit (pkgs.naproche) pname version src;
+
+    outputs = [
+      "out"
+      "settings"
+    ];
+
+    nativeBuildInputs = [
+      writableTmpDirAsHomeHook
+      isabelleWithJars
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      isabelle components -u $(pwd)
+      isabelle scala_build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm644 etc/options $settings/etc/options
+      substitute ${settings} $settings/etc/settings \
+        --replace-fail '@out@' "$out"
+      rm -rf etc
+
+      mkdir -p $out/share/naproche
+      cp -r ./* $out/share/naproche
+
+      runHook postInstall
+    '';
+
+    # TODO: See if failure is expected
+    passthru.tests.isabelle =
+      runCommand "isabelle-naproche-test"
+        {
+          nativeBuildInputs = [
+            writableTmpDirAsHomeHook
+            isabelle
+          ];
+        }
+        ''
+          isabelle naproche_test
+          touch $out
+        '';
+
+    meta = {
+      description = "Write formal proofs in natural language and LaTeX.";
+      homepage = "https://naproche.github.io/";
+      license = lib.licenses.gpl3;
+      maintainers = [
+        lib.maintainers.sempiternal-aurora
+      ];
+      platforms = isabelle.meta.platforms;
+    };
+  }
+)
