From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ant: build optional tasks from their libraries
Date: Thu, 26 Nov 2026 09:01:06 +0000
Message-ID: <593503.patch.1b1a5da89a42@nixpkgs.nixlore.dev>
In-Reply-To: <593503@nixpkgs.nixlore.dev>
References: <593503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593503/commits/1b1a5da89a42de8335f523bd6dca23044b4ba134
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's build.sh only bundles junit and hamcrest into lib/optional;
all other optional libraries are fetched from Maven Central by
fetch.xml. Without them Ant compiles no classes for the affected
optional tasks and ships stub jars, so consumers of those tasks fail
at build time (jogl needs the antlr task).

Fetch the libraries via fetchMavenArtifact into lib/optional before
building. JAI and NetRexx are not on Maven Central, so their stub
jars remain; no nixpkgs package uses those tasks.

Assisted-By: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/an/ant/optional-libs.nix | 129 +++++++++++
 pkgs/by-name/an/ant/package.nix       | 307 ++++++++++++++------------
 2 files changed, 289 insertions(+), 147 deletions(-)
 create mode 100644 pkgs/by-name/an/ant/optional-libs.nix

diff --git a/pkgs/by-name/an/ant/optional-libs.nix b/pkgs/by-name/an/ant/optional-libs.nix
new file mode 100644
index 000000000000..d6ff97e4266e
--- /dev/null
+++ b/pkgs/by-name/an/ant/optional-libs.nix
@@ -0,0 +1,129 @@
+# Libraries needed to compile Ant's optional tasks.
+#
+# Upstream's build.sh only bundles junit and hamcrest into lib/optional;
+# every other optional library is fetched from Maven Central by
+# fetch.xml.  Without them Ant compiles no classes for the affected
+# optional tasks and ships stub jars, which breaks consumers that use
+# those tasks (e.g. jogl needs the antlr task).
+#
+# Mirrors upstream's fetch.xml.  Deliberately not fetched: JAI
+# (javax.media:jai-core / com.sun.media:jai-codec live only in the
+# JBoss repository, not Maven Central) - the stub jars for those
+# tasks remain empty, but no nixpkgs package uses them.
+{
+  fetchMavenArtifact,
+}:
+
+let
+  central = [ "https://repo1.maven.org/maven2" ];
+in
+map (args: fetchMavenArtifact (args // { repos = central; })) [
+  {
+    groupId = "antlr";
+    artifactId = "antlr";
+    version = "2.7.7";
+    hash = "sha256-iPvaS5Ellrn1bo4S5YDMlUus+1F3bs/d0+GPwc9W3Ew=";
+  }
+  {
+    groupId = "org.apache.bcel";
+    artifactId = "bcel";
+    version = "6.12.0";
+    hash = "sha256-ASY549KjB59MnBNQ8YICzqg6cRLvIQ5QyTsLdxrV068=";
+  }
+  {
+    groupId = "bsf";
+    artifactId = "bsf";
+    version = "2.4.0";
+    hash = "sha256-+HN3PeuRwaHBIVD2zbE7ii4bSWp1rJA8S7+hA7Njp8c=";
+  }
+  {
+    groupId = "com.sun.activation";
+    artifactId = "jakarta.activation";
+    version = "2.0.1";
+    hash = "sha256-ueJLfdbgdJVWLqllMb4xMMltuk144d/Yitu96/QzKHE=";
+  }
+  {
+    groupId = "javax.activation";
+    artifactId = "activation";
+    version = "1.1.1";
+    hash = "sha256-rkdRIOn82ZtLALODKb1hzcXrdU7uA/5mwB9Q4TdyT5k=";
+  }
+  {
+    groupId = "commons-logging";
+    artifactId = "commons-logging-api";
+    version = "1.1";
+    hash = "sha256-M6TdR7tHZOTrNpLYY4bReg2YJ/T0uw9wEh76trwDujU=";
+  }
+  {
+    groupId = "commons-net";
+    artifactId = "commons-net";
+    version = "3.13.0";
+    hash = "sha256-nohESvrclGfwvz0yj5O5U42jWpvgXN7kMHZuZP3b1sU=";
+  }
+  {
+    groupId = "jakarta-regexp";
+    artifactId = "jakarta-regexp";
+    version = "1.4";
+    hash = "sha256-heo5hdf+xVLW3m8C2OGHicP81TkIHrjHxETqv2yz97w=";
+  }
+  {
+    groupId = "com.sun.mail";
+    artifactId = "jakarta.mail";
+    version = "2.0.2";
+    hash = "sha256-U28K5d13TiV/MGTxmiuYKqVgcsB8Z1xw+YzcJiBHtLU=";
+  }
+  {
+    groupId = "com.sun.mail";
+    artifactId = "javax.mail";
+    version = "1.6.2";
+    hash = "sha256-RbUV5xBJRMCeRbnHuxzl3/ZASGN0hS3SsugMw3Ut+hE=";
+  }
+  {
+    groupId = "jdepend";
+    artifactId = "jdepend";
+    version = "2.9.1";
+    hash = "sha256-uBBXib1El4NrzsJj1aEtYybU63tP44U10XnkpE3oM3A=";
+  }
+  {
+    groupId = "com.jcraft";
+    artifactId = "jsch";
+    version = "0.1.55";
+    hash = "sha256-1JKxWm0uo/HMOcQiyVPEDBIokHPb6DYNmMD2+ex0/EQ=";
+  }
+  {
+    groupId = "log4j";
+    artifactId = "log4j";
+    version = "1.2.14";
+    hash = "sha256-47/5q2SgmxrCgA87X7Hj2ZcoBkrLbdOSSThQdjikBPs=";
+  }
+  {
+    groupId = "oro";
+    artifactId = "oro";
+    version = "2.0.8";
+    hash = "sha256-4AzNrV3360P97kQjLvZGAr9jgHwtEzp76Dugn9Sa8m4=";
+  }
+  {
+    groupId = "xalan";
+    artifactId = "serializer";
+    version = "2.7.3";
+    hash = "sha256-X2gEus39s8zFLSU4U2+riYZpbWFVmwgQVKQgxlOAZmc=";
+  }
+  {
+    groupId = "xalan";
+    artifactId = "xalan";
+    version = "2.7.3";
+    hash = "sha256-/r1IuxM6lsRHKCITlRprdOp/tFwNiWEhKWwBQxa9prA=";
+  }
+  {
+    groupId = "xml-resolver";
+    artifactId = "xml-resolver";
+    version = "1.2";
+    hash = "sha256-R9zeiYYBkxTveK5ygKlJc6IdLtlQdaQKAAtC2pVkKeE=";
+  }
+  {
+    groupId = "org.tukaani";
+    artifactId = "xz";
+    version = "1.9";
+    hash = "sha256-IRswbPxE+Plt86Cj3a91uoxSie7XfWDXL4ibuFX1NeU=";
+  }
+]
diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index 9292b832f85d..d273beaef091 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -4,6 +4,8 @@
   stdenv,
   jdk,
   jdk8,
+  callPackage,
+  fetchMavenArtifact,
   coreutils,
   gitUpdater,
   versionCheckHook,
@@ -12,153 +14,164 @@
   writeText,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ant";
-  version = "1.10.18";
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchurl {
-    url = "mirror://apache/ant/source/apache-ant-${finalAttrs.version}-src.tar.bz2";
-    hash = "sha256-nItxykMLxRNcSRTTfJR+prjwRMgarjrf/76Pusew4YU=";
-  };
-
-  env.JAVA_HOME = jdk.home;
-
-  buildPhase = ''
-    runHook preBuild
-    ./build.sh
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/share/ant
-    cp -r dist/* $out/share/ant/
-
-    # Do not use upstream's bin/ant launcher: it prefers
-    # $JAVA_HOME/jre/bin/java when it exists, which is the case for
-    # openjdk < 11 in nixpkgs (the jre output is linked into the JDK).
-    # Running that JVM makes java.home resolve to the JRE, where the
-    # launcher cannot find tools.jar, so every <javac> task fails with
-    # "Unable to find a javac compiler".  The launcher below always
-    # uses the JVM from $JAVA_HOME/bin instead.
-    cat > $out/bin/ant <<EOF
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
-            # No JDK or JRE on PATH: fall back to the JDK that ant
-            # itself was built with, so ant still runs for tasks that
-            # do not need a compiler.
-            export JAVA_HOME=${jdk.home}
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
-
-    LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
-
-    if [ -n "\$ANT_LIB" ]; then
-        ANT_LIB_ARG="-Dant.library.dir=\$ANT_LIB"
-    fi
-
-    exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \\
-        -Dant.home=\$ANT_HOME \''${ANT_LIB_ARG:+"\$ANT_LIB_ARG"} \\
-        org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \\
-        -cp "\$CLASSPATH" "\$@"
-    EOF
-
-    chmod +x $out/bin/ant
-    runHook postInstall
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgramArg = "-version";
-
-  passthru = {
-    home = "${finalAttrs.finalPackage}/share/ant";
-    updateScript = gitUpdater {
-      rev-prefix = "rel/";
-      url = "https://gitbox.apache.org/repos/asf/ant";
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    # Libraries for building Ant's optional tasks, fetched from Maven
+    # Central like upstream's fetch.xml does.  Without them the optional
+    # task classes are not compiled and consumers of those tasks (e.g.
+    # jogl needs the antlr task) fail at build time.
+    optionalLibs = callPackage ./optional-libs.nix { };
+  in
+  {
+    pname = "ant";
+    version = "1.10.18";
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchurl {
+      url = "mirror://apache/ant/source/apache-ant-${finalAttrs.version}-src.tar.bz2";
+      hash = "sha256-nItxykMLxRNcSRTTfJR+prjwRMgarjrf/76Pusew4YU=";
     };
-    tests.javac-jdk8 =
-      # Regression test for the ant launcher: it must run the JVM from
-      # $JAVA_HOME/bin.  Upstream's bin/ant prefers $JAVA_HOME/jre/bin/java
-      # when it exists, which is the case for all openjdk < 11 in nixpkgs
-      # (their jre output is linked into the JDK).  Running that JVM makes
-      # java.home resolve into the JRE, where the launcher cannot find
-      # tools.jar, so <javac> fails with "Unable to find a javac compiler".
-      testers.testEqualContents {
-        assertion = "can compile and run a Java file with the JDK given via JAVA_HOME";
-        expected = writeText "expected" "Hello from ant!\n";
-        actual =
-          runCommand "actual"
-            {
-              nativeBuildInputs = [ finalAttrs.finalPackage ];
-              src = ./tests/javac-jdk8;
-              env.JAVA_HOME = jdk8.home;
-            }
-            ''
-              cp -a $src/* .
-              ant
-              ${jdk8.jre}/bin/java -cp build Hello > $out
-            '';
-      };
-  };
-
-  meta = {
-    homepage = "https://ant.apache.org/";
-    description = "Java-based build tool";
-    mainProgram = "ant";
-
-    longDescription = ''
-      Apache Ant is a Java-based build tool.  In theory, it is kind of like
-      Make, but without Make's wrinkles.
-
-      Why another build tool when there is already make, gnumake, nmake, jam,
-      and others? Because all those tools have limitations that Ant's
-      original author couldn't live with when developing software across
-      multiple platforms.  Make-like tools are inherently shell-based -- they
-      evaluate a set of dependencies, then execute commands not unlike what
-      you would issue in a shell.  This means that you can easily extend
-      these tools by using or writing any program for the OS that you are
-      working on.  However, this also means that you limit yourself to the
-      OS, or at least the OS type such as Unix, that you are working on.
-
-      Ant is different.  Instead of a model where it is extended with
-      shell-based commands, Ant is extended using Java classes.  Instead of
-      writing shell commands, the configuration files are XML-based, calling
-      out a target tree where various tasks get executed.  Each task is run
-      by an object that implements a particular Task interface.
+
+    env.JAVA_HOME = jdk.home;
+
+    buildPhase = ''
+      runHook preBuild
+      cp ${toString (map (l: l.passthru.jar) optionalLibs)} lib/optional/
+      ./build.sh
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin $out/share/ant
+      cp -r dist/* $out/share/ant/
+
+      # Do not use upstream's bin/ant launcher: it prefers
+      # $JAVA_HOME/jre/bin/java when it exists, which is the case for
+      # openjdk < 11 in nixpkgs (the jre output is linked into the JDK).
+      # Running that JVM makes java.home resolve to the JRE, where the
+      # launcher cannot find tools.jar, so every <javac> task fails with
+      # "Unable to find a javac compiler".  The launcher below always
+      # uses the JVM from $JAVA_HOME/bin instead.
+      cat > $out/bin/ant <<EOF
+      #! ${stdenv.shell} -e
+
+      ANT_HOME=$out/share/ant
+
+      # Find the JDK by looking for javac.  As a fall-back, find the
+      # JRE by looking for java.  The latter allows just the JRE to be
+      # used with (say) ECJ as the compiler.  Finally, allow the GNU
+      # JVM.
+      if [ -z "\''${JAVA_HOME-}" ]; then
+          for i in javac java gij; do
+              if p="\$(type -p \$i)"; then
+                  export JAVA_HOME="\$(${coreutils}/bin/dirname \$(${coreutils}/bin/dirname \$(${coreutils}/bin/readlink -f \$p)))"
+                  break
+              fi
+          done
+          if [ -z "\''${JAVA_HOME-}" ]; then
+              # No JDK or JRE on PATH: fall back to the JDK that ant
+              # itself was built with, so ant still runs for tasks that
+              # do not need a compiler.
+              export JAVA_HOME=${jdk.home}
+          fi
+      fi
+
+      if [ -z \$NIX_JVM ]; then
+          if [ -e \$JAVA_HOME/bin/java ]; then
+              NIX_JVM=\$JAVA_HOME/bin/java
+          elif [ -e \$JAVA_HOME/bin/gij ]; then
+              NIX_JVM=\$JAVA_HOME/bin/gij
+          else
+              NIX_JVM=java
+          fi
+      fi
+
+      LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
+
+      if [ -n "\$ANT_LIB" ]; then
+          ANT_LIB_ARG="-Dant.library.dir=\$ANT_LIB"
+      fi
+
+      exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \\
+          -Dant.home=\$ANT_HOME \''${ANT_LIB_ARG:+"\$ANT_LIB_ARG"} \\
+          org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \\
+          -cp "\$CLASSPATH" "\$@"
+      EOF
+
+      chmod +x $out/bin/ant
+      runHook postInstall
     '';
 
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.java ];
-    platforms = lib.platforms.all;
-  };
-})
+    nativeInstallCheckInputs = [
+      versionCheckHook
+    ];
+    doInstallCheck = true;
+    versionCheckProgramArg = "-version";
+
+    passthru = {
+      home = "${finalAttrs.finalPackage}/share/ant";
+      updateScript = gitUpdater {
+        rev-prefix = "rel/";
+        url = "https://gitbox.apache.org/repos/asf/ant";
+      };
+      tests.javac-jdk8 =
+        # Regression test for the ant launcher: it must run the JVM from
+        # $JAVA_HOME/bin.  Upstream's bin/ant prefers $JAVA_HOME/jre/bin/java
+        # when it exists, which is the case for all openjdk < 11 in nixpkgs
+        # (their jre output is linked into the JDK).  Running that JVM makes
+        # java.home resolve into the JRE, where the launcher cannot find
+        # tools.jar, so <javac> fails with "Unable to find a javac compiler".
+        testers.testEqualContents {
+          assertion = "can compile and run a Java file with the JDK given via JAVA_HOME";
+          expected = writeText "expected" "Hello from ant!\n";
+          actual =
+            runCommand "actual"
+              {
+                nativeBuildInputs = [ finalAttrs.finalPackage ];
+                src = ./tests/javac-jdk8;
+                env.JAVA_HOME = jdk8.home;
+              }
+              ''
+                cp -a $src/* .
+                ant
+                ${jdk8.jre}/bin/java -cp build Hello > $out
+              '';
+        };
+    };
+
+    meta = {
+      homepage = "https://ant.apache.org/";
+      description = "Java-based build tool";
+      mainProgram = "ant";
+
+      longDescription = ''
+        Apache Ant is a Java-based build tool.  In theory, it is kind of like
+        Make, but without Make's wrinkles.
+
+        Why another build tool when there is already make, gnumake, nmake, jam,
+        and others? Because all those tools have limitations that Ant's
+        original author couldn't live with when developing software across
+        multiple platforms.  Make-like tools are inherently shell-based -- they
+        evaluate a set of dependencies, then execute commands not unlike what
+        you would issue in a shell.  This means that you can easily extend
+        these tools by using or writing any program for the OS that you are
+        working on.  However, this also means that you limit yourself to the
+        OS, or at least the OS type such as Unix, that you are working on.
+
+        Ant is different.  Instead of a model where it is extended with
+        shell-based commands, Ant is extended using Java classes.  Instead of
+        writing shell commands, the configuration files are XML-based, calling
+        out a target tree where various tasks get executed.  Each task is run
+        by an object that implements a particular Task interface.
+      '';
+
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      teams = [ lib.teams.java ];
+      platforms = lib.platforms.all;
+    };
+  }
+)
