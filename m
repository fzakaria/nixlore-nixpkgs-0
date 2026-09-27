From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/62] isabelleComponents.flatlaf: init at 3.6.2
Date: Sun, 27 Sep 2026 12:05:19 +0000
Message-ID: <567461.patch.9dbf1ab1e62c@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/9dbf1ab1e62cd6e50b18dd1adebd6c0861cedbb2
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 10 ++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/flatlaf/default.nix | 86 +++++++++++++++++++
 3 files changed, 93 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/flatlaf/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index c7c0b1cf0781..a788785fb89c 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/csdp-6.1.1-1' '${isabelleComponents.csdp.settings}' \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
+      --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
@@ -120,9 +121,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
 
     rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
-           contrib/e-3.2 contrib/jdk-21.0.9 contrib/nunchaku-0.5 contrib/polyml-5.9.2-2 \
-           contrib/spass-3.8ds-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 \
-           contrib/vscodium-* contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
+           contrib/e-3.2 contrib/flatlaf-3.6.2 contrib/jdk-21.0.9 contrib/nunchaku-0.5 \
+           contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
+           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4 \
+           contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -173,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
       ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
     done
     echo "Building isabelle setup"
-    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/maven2/org/scala-lang/scala3-interfaces/${scala_3.version}/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/maven2/org/scala-lang/scala3-compiler_3/${scala_3.version}/scala3-compiler_3-${scala_3.version}.jar:./contrib/flatlaf-3.6.2/lib/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
+    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/maven2/org/scala-lang/scala3-interfaces/${scala_3.version}/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/maven2/org/scala-lang/scala3-compiler_3/${scala_3.version}/scala3-compiler_3-${scala_3.version}.jar:${isabelleComponents.flatlaf}/share/java/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
     jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
     rm -rf "$TARGET_DIR/isabelle"
 
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 194f4100726f..1d529a28c58f 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -9,6 +9,7 @@ lib.makeScope newScope (self: {
   csdp = self.callPackage ./csdp { };
   cvc5 = self.callPackage ./cvc5 { };
   e = self.callPackage ./e { };
+  flatlaf = self.callPackage ./flatlaf { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
   nunchaku = self.callPackage ./nunchaku { };
diff --git a/pkgs/by-name/is/isabelleComponents/flatlaf/default.nix b/pkgs/by-name/is/isabelleComponents/flatlaf/default.nix
new file mode 100644
index 000000000000..2cf05ada469f
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/flatlaf/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  writeTextFile,
+  autoPatchelfHook,
+  jdk,
+  isabelle,
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    inherit (stdenvNoCC.hostPlatform) isDarwin isAarch64 extensions;
+
+    settings = writeTextFile {
+      name = "flatlaf-settings";
+      text = ''
+        ISABELLE_FLATLAF_HOME=@out@
+
+        classpath "$ISABELLE_FLATLAF_HOME/share/java/flatlaf-${finalAttrs.version}-no-natives.jar:$ISABELLE_FLATLAF_HOME/share/java/flatlaf-extras-${finalAttrs.version}.jar"
+
+        isabelle_scala_service "isabelle.FlatLightLaf"
+        isabelle_scala_service "isabelle.FlatDarkLaf"
+        isabelle_scala_service "isabelle.FlatMacLightLaf"
+        isabelle_scala_service "isabelle.FlatMacDarkLaf"
+      '';
+    };
+
+    nativeLibrary = "flatlaf-${finalAttrs.version}-${if isDarwin then "macos" else "linux"}-${
+      if isAarch64 then "arm64" else "x86_64"
+    }${extensions.sharedLibrary}";
+  in
+  {
+    pname = "flatlaf";
+    version = "3.6.2";
+
+    outputs = [
+      "out"
+      "settings"
+    ];
+
+    src = fetchurl {
+      url = "https://isabelle.in.tum.de/components/flatlaf-${finalAttrs.version}.tar.gz";
+      hash = "sha256-em1UhYwcg6/mXo4a+FrRgb56SEy9rTlKEQ+jU9ENUD4=";
+    };
+
+    nativeBuildInputs = lib.optionals (!isDarwin) [
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      jdk
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/java
+      cp lib/*.jar $out/share/java
+      cp lib/${nativeLibrary} $out/share/java
+
+      mkdir -p $settings/etc
+      substitute ${settings} $settings/etc/settings \
+        --replace-fail '@out@' "$out"
+
+      runHook postInstall
+    '';
+
+    preFixup = lib.optionalString (!isDarwin) ''
+      addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
+    '';
+
+    meta = {
+      description = "Swing Look and Feel";
+      homepage = "https://www.formdev.com/flatlaf";
+      sourceProvenance = with lib.sourceTypes; [
+        binaryNativeCode
+        binaryBytecode
+      ];
+      license = lib.licenses.asl20;
+      maintainers = [ lib.maintainers.sempiternal-aurora ];
+      platforms = isabelle.meta.platforms;
+    };
+  }
+)
