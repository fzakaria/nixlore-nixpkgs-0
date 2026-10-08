From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildJavaPackage: init
Date: Thu, 08 Oct 2026 15:06:27 +0000
Message-ID: <571763.patch.a89553c9bfcd@nixpkgs.nixlore.dev>
In-Reply-To: <571763@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763/commits/a89553c9bfcdb09c54eba4e9c52080ba91449fcf
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.8 Flash (high)
---
 .../build-java-package/default.nix            | 149 ++++++++++++++++++
 pkgs/test/build-java-package/default.nix      | 141 +++++++++++++++++
 pkgs/test/default.nix                         |   2 +
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 293 insertions(+)
 create mode 100644 pkgs/build-support/build-java-package/default.nix
 create mode 100644 pkgs/test/build-java-package/default.nix

diff --git a/pkgs/build-support/build-java-package/default.nix b/pkgs/build-support/build-java-package/default.nix
new file mode 100644
index 000000000000..ff960cd7299d
--- /dev/null
+++ b/pkgs/build-support/build-java-package/default.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPackages,
+  jdk ? buildPackages.jdk,
+  stripJavaArchivesHook ? buildPackages.stripJavaArchivesHook,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "classpath"
+    "propagatedClasspath"
+    "extraClasspath"
+    "javaRelease"
+    "encoding"
+    "javaSourceDir"
+    "excludeSourcePatterns"
+    "resourcesDir"
+    "javacFlags"
+    "jarName"
+    "jdk"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    args@{
+      pname,
+      version,
+      src,
+
+      # List of Java dependencies whose `share/java/*.jar` files are added to the compilation classpath and `buildInputs`
+      classpath ? [ ],
+
+      # Propagated using `propagatedBuildInputs`
+      propagatedClasspath ? [ ],
+      extraClasspath ? "",
+
+      # Java release version passed to `javac --release`.
+      # If set to `null`, use `-source`/`-target` via `javacFlags`, or let `javac` decide.
+      javaRelease ? null,
+      encoding ? "UTF-8",
+      javaSourceDir ? "src/main/java",
+      excludeSourcePatterns ? [ ],
+      resourcesDir ? "src/main/resources",
+      javacFlags ? [ ],
+      jarName ? finalAttrs.pname,
+
+      # Compiler derivation to use in `nativeBuildInputs`
+      jdk' ? (args.jdk or jdk),
+
+      meta ? { },
+      passthru ? { },
+      ...
+    }:
+    let
+      releaseArg = lib.optionalString (javaRelease != null) "--release ${toString javaRelease}";
+      allClasspath = classpath ++ propagatedClasspath;
+      copyResources = lib.optionalString (resourcesDir != null) ''
+        if [ -d "${resourcesDir}" ]; then
+          cp -r ${resourcesDir}/. build/classes/ 2>/dev/null || true
+        fi
+      '';
+    in
+    {
+      __structuredAttrs = args.__structuredAttrs or true;
+      strictDeps = args.strictDeps or true;
+
+      nativeBuildInputs = [
+        jdk'
+        stripJavaArchivesHook
+      ]
+      ++ (args.nativeBuildInputs or [ ]);
+
+      buildInputs = allClasspath ++ (args.buildInputs or [ ]);
+      propagatedBuildInputs = propagatedClasspath ++ (args.propagatedBuildInputs or [ ]);
+
+      buildPhase =
+        args.buildPhase or ''
+          runHook preBuild
+
+          mkdir -p build/classes
+
+          find ${javaSourceDir} -name "*.java" \
+            ! -path "./META-INF/*" \
+            ${lib.concatMapStrings (pat: "! -path '${pat}' ") excludeSourcePatterns} \
+            > sources.txt
+
+          build_cp=""
+          ${lib.concatMapStringsSep "\n" (dep: ''
+            if [ -d "${dep}/share/java" ]; then
+              for j in "${dep}/share/java"/*.jar; do
+                [ -e "$j" ] || continue
+                if [ -L "$j" ] && [ -e "$(readlink -f "$j")" ]; then
+                  continue
+                fi
+                build_cp="''${build_cp:+$build_cp:}$j"
+              done
+            fi
+          '') allClasspath}
+          if [ -n "${extraClasspath}" ]; then
+            build_cp="''${build_cp:+$build_cp:}${extraClasspath}"
+          fi
+
+          cp_arg=""
+          if [ -n "$build_cp" ]; then
+            cp_arg="-classpath $build_cp"
+          fi
+
+          javac \
+            ${releaseArg} \
+            -encoding ${encoding} \
+            $cp_arg \
+            ${lib.escapeShellArgs javacFlags} \
+            -d build/classes \
+            @sources.txt
+
+          ${copyResources}
+
+          jar cf ${jarName}-${finalAttrs.version}.jar -C build/classes .
+
+          runHook postBuild
+        '';
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          install -Dm644 ${jarName}-${finalAttrs.version}.jar \
+            $out/share/java/${jarName}-${finalAttrs.version}.jar
+          ln -s ${jarName}-${finalAttrs.version}.jar \
+            $out/share/java/${jarName}.jar
+
+          runHook postInstall
+        '';
+
+      passthru = {
+        inherit classpath propagatedClasspath;
+      }
+      // passthru;
+
+      meta = {
+        platforms = lib.platforms.all;
+        sourceProvenance = with lib.sourceTypes; [ fromSource ];
+      }
+      // meta;
+    };
+}
diff --git a/pkgs/test/build-java-package/default.nix b/pkgs/test/build-java-package/default.nix
new file mode 100644
index 000000000000..610f89e67474
--- /dev/null
+++ b/pkgs/test/build-java-package/default.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  buildJavaPackage,
+  runCommand,
+  writeTextDir,
+}:
+
+let
+  # Basic standalone Java lib
+  basicSrc = writeTextDir "src/main/java/org/nixos/test/Greeter.java" ''
+    package org.nixos.test;
+
+    public class Greeter {
+      public static String greet(String name) {
+        return "Hello, " + name + "!";
+      }
+    }
+  '';
+
+  basic = buildJavaPackage (finalAttrs: {
+    pname = "test-greeter";
+    version = "1.0.0";
+    src = basicSrc;
+
+    meta = {
+      description = "Basic Java test package";
+      license = lib.licenses.mit;
+    };
+  });
+
+  # Package with a dependency on another buildJavaPackage
+  dependentSrc = writeTextDir "src/main/java/org/nixos/test/App.java" ''
+    package org.nixos.test;
+
+    public class App {
+      public static void main(String[] args) {
+        System.out.println(Greeter.greet("Nixpkgs"));
+      }
+    }
+  '';
+
+  dependent = buildJavaPackage (finalAttrs: {
+    pname = "test-app";
+    version = "2.0.0";
+    src = dependentSrc;
+    classpath = [ basic ];
+
+    meta = {
+      description = "Dependent Java test package";
+      license = lib.licenses.mit;
+    };
+  });
+
+  # Package with custom compiler flags and javaRelease = null
+  customFlagsSrc = writeTextDir "src/main/java/org/nixos/test/Custom.java" ''
+    package org.nixos.test;
+
+    public class Custom {
+      public static int getValue() {
+        return 42;
+      }
+    }
+  '';
+
+  customFlags = buildJavaPackage (finalAttrs: {
+    pname = "test-custom-flags";
+    version = "1.0.0";
+    src = customFlagsSrc;
+    javaRelease = null;
+    javacFlags = [
+      "-source=8"
+      "-target=8"
+    ];
+
+    meta = {
+      description = "Custom javac flags test package";
+      license = lib.licenses.mit;
+    };
+  });
+
+  # Package with bundled resources
+  resourcesSrc = runCommand "test-resources-src" { } ''
+    mkdir -p $out/src/main/java/org/nixos/test
+    cat <<'EOF' > $out/src/main/java/org/nixos/test/ResourceHolder.java
+    package org.nixos.test;
+    public class ResourceHolder {}
+    EOF
+
+    mkdir -p $out/src/main/resources
+    echo "test_key=test_value" > $out/src/main/resources/test.properties
+  '';
+
+  resources = buildJavaPackage (finalAttrs: {
+    pname = "test-resources";
+    version = "1.0.0";
+    src = resourcesSrc;
+
+    meta = {
+      description = "Resource bundling test package";
+      license = lib.licenses.mit;
+    };
+  });
+
+  overridden = basic.overrideAttrs (old: {
+    pname = "test-greeter-overridden";
+  });
+
+in
+runCommand "build-java-package-tests"
+  {
+    passthru = {
+      inherit
+        basic
+        dependent
+        customFlags
+        resources
+        overridden
+        ;
+    };
+  }
+  ''
+    set -Eeuo pipefail
+
+    test -f "${basic}/share/java/test-greeter-1.0.0.jar"
+    test -L "${basic}/share/java/test-greeter.jar"
+
+    test -f "${dependent}/share/java/test-app-2.0.0.jar"
+    test -L "${dependent}/share/java/test-app.jar"
+
+    test -f "${customFlags}/share/java/test-custom-flags-1.0.0.jar"
+    test -L "${customFlags}/share/java/test-custom-flags.jar"
+
+    test -f "${resources}/share/java/test-resources-1.0.0.jar"
+    test -L "${resources}/share/java/test-resources.jar"
+
+    test -f "${overridden}/share/java/test-greeter-overridden-1.0.0.jar"
+    test -L "${overridden}/share/java/test-greeter-overridden.jar"
+
+    mkdir $out
+    touch $out/success
+  ''
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index b44d86db0dc8..9eafd00e6f29 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -289,4 +289,6 @@ in
   home-assistant-components = recurseIntoAttrs pkgs.home-assistant.tests.components;
 
   openscad = recurseIntoAttrs (callPackage ../build-support/openscad/tests { });
+
+  buildJavaPackage = callPackage ./build-java-package { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c22f3dc78d56..953bdcbbf655 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3741,6 +3741,7 @@ with pkgs;
 
   openjdk = jdk;
   openjdk_headless = jdk_headless;
+  buildJavaPackage = callPackage ../build-support/build-java-package { };
 
   graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
   buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };
