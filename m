From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/62] isabelleComponents.setup: init at 2025-2
Date: Sun, 27 Sep 2026 12:05:21 +0000
Message-ID: <567461.patch.ddbca51e34f3@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/ddbca51e34f3f1fc328250de71030d928f03edaf
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 29 ++------
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/setup/default.nix   | 73 +++++++++++++++++++
 3 files changed, 80 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/setup/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index bd58e4f14821..cdf90d775495 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -6,7 +6,6 @@
   coreutils,
   net-tools,
   rlwrap,
-  perl,
   procps,
   makeDesktopItem,
   copyDesktopItems,
@@ -110,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
+      --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
@@ -122,10 +122,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
 
     rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
-           contrib/e-3.2 contrib/flatlaf-3.6.2 contrib/jdk-21.0.9 contrib/nunchaku-0.5 \
-           contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
-           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
-           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
+           contrib/e-3.2 contrib/flatlaf-3.6.2 contrib/isabelle_setup-20250613 \
+           contrib/jdk-21.0.9 contrib/nunchaku-0.5 contrib/polyml-5.9.2-2 \
+           contrib/scala-3.3.4 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
+           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4 \
+           contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -157,29 +158,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    setup_name=$(basename contrib/isabelle_setup*)
-
     # Stop Isabelle trying to use `/tmp`.
     user_home="$(bin/isabelle getenv -b ISABELLE_HOME_USER)"
     mkdir -p "$user_home/etc"
     echo 'ISABELLE_TMP_PREFIX="$TMPDIR/isabelle"' > "$user_home/etc/settings"
 
-    #The following is adapted from https://isabelle.sketis.net/repos/isabelle/file/Isabelle2021-1/Admin/lib/Tools/build_setup
-    TARGET_DIR="contrib/$setup_name/lib"
-    rm -rf "$TARGET_DIR"
-    mkdir -p "$TARGET_DIR/isabelle/setup"
-    declare -a ARGS=("-Xlint:unchecked")
-
-    SOURCES="$(${perl}/bin/perl -e 'while (<>) { if (m/(\S+\.java)/)  { print "$1 "; } }' "src/Tools/Setup/etc/build.props")"
-    for SRC in $SOURCES
-    do
-      ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
-    done
-    echo "Building isabelle setup"
-    javac -d "$TARGET_DIR" -classpath "${isabelleComponents.scala}/lib/scala3-interfaces-${isabelleComponents.scala.version}.jar:${isabelleComponents.scala}/lib/scala3-compiler_3-${isabelleComponents.scala.version}.jar:${isabelleComponents.flatlaf}/share/java/flatlaf-3.6.2-no-natives.jar" "''${ARGS[@]}"
-    jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
-    rm -rf "$TARGET_DIR/isabelle"
-
     bin/isabelle scala_build
 
     echo "Building HOL heap"
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index ab75edceaf2c..b553fe36e3a5 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -15,6 +15,7 @@ lib.makeScope newScope (self: {
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
   scala = self.callPackage ./scala { };
+  setup = self.callPackage ./setup { };
   sha1 = self.callPackage ./sha1 { };
   spass = self.callPackage ./spass { };
   vampire = self.callPackage ./vampire { };
diff --git a/pkgs/by-name/is/isabelleComponents/setup/default.nix b/pkgs/by-name/is/isabelleComponents/setup/default.nix
new file mode 100644
index 000000000000..bde3c8cbe91f
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/setup/default.nix
@@ -0,0 +1,73 @@
+{
+  stdenvNoCC,
+  perl,
+  scala,
+  jdk,
+  flatlaf,
+  bash_process,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "isabelle-setup";
+  inherit (bash_process) src version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace src/Tools/Setup/src/Environment.java \
+      --replace-fail 'cmd.add("/usr/bin/env");' "" \
+      --replace-fail 'cmd.add("bash");' "cmd.add(\"$SHELL\");"
+  '';
+
+  nativeBuildInputs = [
+    jdk
+    perl
+  ];
+
+  buildInputs = [
+    flatlaf
+    scala
+  ];
+
+  extraAutoPatchelfLibs = [
+    "${jdk}/lib/openjdk/lib"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # The following is adapted from https://isabelle.in.tum.de/repos/isabelle/file/Isabelle2021-1/Admin/lib/Tools/build_setup
+    TARGET_DIR="build"
+    rm -rf "$TARGET_DIR"
+    mkdir -p "$TARGET_DIR/isabelle/setup"
+    declare -a ARGS=("-Xlint:unchecked")
+
+    SOURCES="$(${perl}/bin/perl -e 'while (<>) { if (m/(\S+\.java)/)  { print "$1 "; } }' "src/Tools/Setup/etc/build.props")"
+    for SRC in $SOURCES
+    do
+      ARGS["''${#ARGS[@]}"]="src/Tools/Setup/$SRC"
+    done
+    CLASSPATH="${scala}/lib/scala3-interfaces-${scala.version}.jar:${scala}/lib/scala3-compiler_3-${scala.version}.jar:${flatlaf}/share/java/flatlaf-${flatlaf.version}-no-natives.jar"
+    javac -d "$TARGET_DIR" -classpath "$CLASSPATH" "''${ARGS[@]}"
+    jar -c -f "$TARGET_DIR/isabelle_setup.jar" -e "isabelle.setup.Setup" -C "$TARGET_DIR" isabelle
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $TARGET_DIR/isabelle_setup.jar $out/lib/isabelle_setup.jar
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "setup-settings";
+    text = ''
+      ISABELLE_SETUP_JAR=${finalAttrs.finalPackage}/lib/isabelle_setup.jar
+      classpath "$ISABELLE_SETUP_JAR"
+    '';
+    destination = "/etc/settings";
+  };
+})
