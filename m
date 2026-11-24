From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ant: build from source
Date: Tue, 24 Nov 2026 10:16:22 +0000
Message-ID: <592514.patch.f03e2db3a637@nixpkgs.nixlore.dev>
In-Reply-To: <592514@nixpkgs.nixlore.dev>
References: <592514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592514/commits/f03e2db3a637b8d36df8f596525ae152fed46394
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant/package.nix | 81 +++++++++------------------------
 1 file changed, 21 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index 2307dfca5d40..5e8f625ca127 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -2,7 +2,7 @@
   fetchurl,
   lib,
   stdenv,
-  coreutils,
+  jdk,
   makeWrapper,
   gitUpdater,
 }:
@@ -10,73 +10,34 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "ant";
   version = "1.10.18";
-
-  nativeBuildInputs = [ makeWrapper ];
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
-    url = "mirror://apache/ant/binaries/apache-ant-${finalAttrs.version}-bin.tar.bz2";
-    hash = "sha256-vBK+cMtcGwdMHnPYKj89pV88ZbigxzQqbrbR0CQmUoA=";
+    url = "mirror://apache/ant/source/apache-ant-${finalAttrs.version}-src.tar.bz2";
+    hash = "sha256-nItxykMLxRNcSRTTfJR+prjwRMgarjrf/76Pusew4YU=";
   };
 
-  installPhase = ''
-    mkdir -p $out/bin $out/share/ant
-    mv * $out/share/ant/
-
-    # Get rid of the manual (35 MiB).  Maybe we should put this in a
-    # separate output.  Keep the antRun script since it's vanilla sh
-    # and needed for the <exec/> task (but since we set ANT_HOME to
-    # a weird value, we have to move antRun to a weird location).
-    # Get rid of the other Ant scripts since we provide our own.
-    mv $out/share/ant/bin/antRun $out/bin/
-    rm -rf $out/share/ant/{manual,bin,WHATSNEW}
-    mkdir $out/share/ant/bin
-    mv $out/bin/antRun $out/share/ant/bin/
-
-    cat >> $out/bin/ant <<EOF
-    #! ${stdenv.shell} -e
-
-    ANT_HOME=$out/share/ant
-
-    # Find the JDK by looking for javac.  As a fall-back, find the
-    # JRE by looking for java.  The latter allows just the JRE to be
-    # used with (say) ECJ as the compiler.  Finally, allow the GNU
-    # JVM.
-    if [ -z "\''${JAVA_HOME-}" ]; then
-        for i in javac java gij; do
-            if p="\$(type -p \$i)"; then
-                export JAVA_HOME="\$(${coreutils}/bin/dirname \$(${coreutils}/bin/dirname \$(${coreutils}/bin/readlink -f \$p)))"
-                break
-            fi
-        done
-        if [ -z "\''${JAVA_HOME-}" ]; then
-            echo "\$0: cannot find the JDK or JRE" >&2
-            exit 1
-        fi
-    fi
-
-    if [ -z \$NIX_JVM ]; then
-        if [ -e \$JAVA_HOME/bin/java ]; then
-            NIX_JVM=\$JAVA_HOME/bin/java
-        elif [ -e \$JAVA_HOME/bin/gij ]; then
-            NIX_JVM=\$JAVA_HOME/bin/gij
-        else
-            NIX_JVM=java
-        fi
-    fi
+  nativeBuildInputs = [ makeWrapper ];
 
-    LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
+  env.JAVA_HOME = jdk.home;
 
-    if [ -n "\$ANT_LIB" ]; then
-        ANT_LIB_ARG="-Dant.library.dir=\$ANT_LIB"
-    fi
+  buildPhase = ''
+    runHook preBuild
+    ./build.sh
+    runHook postBuild
+  '';
 
-    exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \\
-        -Dant.home=\$ANT_HOME \''${ANT_LIB_ARG:+"\$ANT_LIB_ARG"} \\
-        org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \\
-        -cp "\$CLASSPATH" "\$@"
-    EOF
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/ant
+    cp -r dist/* $out/share/ant/
 
-    chmod +x $out/bin/ant
+    # upstream dist/bin/ant honours JAVA_HOME, then falls back to `java`
+    # on PATH — so add our JDK as a *fallback*, user's JDK still wins
+    makeWrapper $out/share/ant/bin/ant $out/bin/ant \
+      --suffix PATH : ${lib.makeBinPath [ jdk ]}
+    runHook postInstall
   '';
 
   passthru = {
