From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/62] isabelleComponents.kodkodi: init at 1.5.7
Date: Sun, 27 Sep 2026 12:05:22 +0000
Message-ID: <567461.patch.ae87bd552794@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/ae87bd552794f6c22efd3ce27645cad72b8721b7
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 20 ++----
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/kodkodi/default.nix | 69 +++++++++++++++++++
 3 files changed, 76 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/kodkodi/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index cdf90d775495..06289544554f 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.nunchaku
     isabelleComponents.bash_process
     isabelleComponents.scala
+    isabelleComponents.kodkodi
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -111,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
+      --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -123,10 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
            contrib/e-3.2 contrib/flatlaf-3.6.2 contrib/isabelle_setup-20250613 \
-           contrib/jdk-21.0.9 contrib/nunchaku-0.5 contrib/polyml-5.9.2-2 \
-           contrib/scala-3.3.4 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
-           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4 \
-           contrib/zipperposition-2.1-1
+           contrib/jdk-21.0.9 contrib/kodkodi-1.5.7 contrib/nunchaku-0.5 \
+           contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
+           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
+           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -143,16 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString z3Available ''
     substituteInPlace etc/components \
       --replace-fail 'contrib/z3-${isabelleComponents.z3.version}' '${isabelleComponents.z3.settings}'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for d in contrib/kodkodi-*/jni/${platform}; do
-      patchelf --set-rpath "${
-        lib.concatStringsSep ":" [
-          "${isabelleComponents.jdk}/lib/openjdk/lib/server"
-          "${lib.getLib stdenv.cc.cc}/lib"
-        ]
-      }" $d/*.so
-    done
   '';
 
   buildPhase = ''
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index b553fe36e3a5..91cb75e63390 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -12,6 +12,7 @@ lib.makeScope newScope (self: {
   flatlaf = self.callPackage ./flatlaf { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
+  kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
   scala = self.callPackage ./scala { };
diff --git a/pkgs/by-name/is/isabelleComponents/kodkodi/default.nix b/pkgs/by-name/is/isabelleComponents/kodkodi/default.nix
new file mode 100644
index 000000000000..8acf91032a59
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/kodkodi/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  writeTextFile,
+  autoPatchelfHook,
+  jdk,
+  isabelle,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kodkodi";
+  version = "1.5.7";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/kodkodi-${finalAttrs.version}.tar.gz";
+    hash = "sha256-BY5I2vLexZwTJnhSIIPciv08Cby4E8OhGpKNPO+RDqE=";
+  };
+
+  nativeBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    jdk
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/examples $out/share/java
+    cp bin/kodkodi $out/bin
+    cp jar/*.jar $out/share/java
+    cp examples/*.kki $out/examples
+  ''
+  + lib.optionalString stdenv.hostPlatform.isx86_64 ''
+    mkdir -p $out/lib
+    cp jni/${isabelle.platform}/*${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "kodkodi-settings";
+    text = ''
+      KODKODI="${finalAttrs.finalPackage}"
+      KODKODI_VERSION="${finalAttrs.version}"
+
+      KODKODI_CLASSPATH="$KODKODI/share/java/antlr-runtime-3.1.1.jar:$KODKODI/share/java/kodkod-1.5.jar:$KODKODI/share/java/kodkodi-$KODKODI_VERSION.jar:$KODKODI/share/java/sat4j-2.3.jar"
+      classpath "$KODKODI_CLASSPATH"
+    ''
+    + (
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          export LD_LIBRARY_PATH="$KODKODI/lib:$LD_LIBRARY_PATH"
+        ''
+      else
+        ''
+          export JAVA_LIBRARY_PATH="$KODKODI/lib:$JAVA_LIBRARY_PATH"
+        ''
+    );
+    destination = "/etc/settings";
+  };
+})
