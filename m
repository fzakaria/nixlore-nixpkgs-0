From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/62] isabelleComponents.scala: init at 3.3.4
Date: Sun, 27 Sep 2026 12:05:20 +0000
Message-ID: <567461.patch.d072d837bc2e@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/d072d837bc2ec34babf1375456adeff4ac292277
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 11 ++++---
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/scala/default.nix   | 31 +++++++++++++++++++
 3 files changed, 38 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/scala/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index a788785fb89c..bd58e4f14821 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -5,7 +5,6 @@
   fetchurl,
   coreutils,
   net-tools,
-  scala_3,
   rlwrap,
   perl,
   procps,
@@ -71,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.zipperposition
     isabelleComponents.nunchaku
     isabelleComponents.bash_process
+    isabelleComponents.scala
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
+      --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
@@ -122,9 +123,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
            contrib/e-3.2 contrib/flatlaf-3.6.2 contrib/jdk-21.0.9 contrib/nunchaku-0.5 \
-           contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
-           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4 \
-           contrib/zipperposition-2.1-1
+           contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
+           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
+           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -175,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
       ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
     done
     echo "Building isabelle setup"
-    javac -d "$TARGET_DIR" -classpath "${scala_3.bare}/maven2/org/scala-lang/scala3-interfaces/${scala_3.version}/scala3-interfaces-${scala_3.version}.jar:${scala_3.bare}/maven2/org/scala-lang/scala3-compiler_3/${scala_3.version}/scala3-compiler_3-${scala_3.version}.jar:${isabelleComponents.flatlaf}/share/java/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
+    javac -d "$TARGET_DIR" -classpath "${isabelleComponents.scala}/lib/scala3-interfaces-${isabelleComponents.scala.version}.jar:${isabelleComponents.scala}/lib/scala3-compiler_3-${isabelleComponents.scala.version}.jar:${isabelleComponents.flatlaf}/share/java/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
     jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
     rm -rf "$TARGET_DIR/isabelle"
 
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 1d529a28c58f..ab75edceaf2c 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -14,6 +14,7 @@ lib.makeScope newScope (self: {
   jdk = self.callPackage ./jdk { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
+  scala = self.callPackage ./scala { };
   sha1 = self.callPackage ./sha1 { };
   spass = self.callPackage ./spass { };
   vampire = self.callPackage ./vampire { };
diff --git a/pkgs/by-name/is/isabelleComponents/scala/default.nix b/pkgs/by-name/is/isabelleComponents/scala/default.nix
new file mode 100644
index 000000000000..d6da5fae6332
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/scala/default.nix
@@ -0,0 +1,31 @@
+{
+  scala_3,
+  fetchurl,
+}:
+
+scala_3.bare.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    version = "3.3.4";
+
+    outputs = [
+      "out"
+      "settings"
+    ];
+
+    src = fetchurl {
+      url = "https://isabelle.in.tum.de/components/scala-${finalAttrs.version}.tar.gz";
+      hash = "sha256-qWhl7Z7v8ll1y8brUsNGmehQ4pmOmqxReEWAEFW3TC0=";
+    };
+
+    postPatch = ''
+      rm LICENSE README VERSION
+    '';
+
+    postInstall = ''
+      mkdir -p $settings/etc
+      substitute $out/etc/settings $settings/etc/settings \
+        --replace-fail '$COMPONENT' "$out"
+      rm -rf $out/etc
+    '';
+  }
+)
