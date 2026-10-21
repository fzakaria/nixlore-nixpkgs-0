From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin: generate cacerts from cacert
Date: Wed, 21 Oct 2026 23:00:46 +0000
Message-ID: <577094.patch.f2957b081271@nixpkgs.nixlore.dev>
In-Reply-To: <577094@nixpkgs.nixlore.dev>
References: <577094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577094/commits/f2957b081271777e3141ea91c8ed22c752f3c919
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../development/compilers/openjdk/generic.nix |   2 +
 .../compilers/semeru-bin/jdk-linux.nix        |   7 +-
 .../compilers/temurin-bin/jdk-linux-base.nix  | 243 ++++++++++--------
 3 files changed, 141 insertions(+), 111 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 78980adcf797..fc7978e79e00 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -124,6 +124,8 @@ let
   jdk-bootstrap' = jdk-bootstrap.override {
     # when building a headless jdk, also bootstrap it with a headless jdk
     gtkSupport = !headless;
+    # its trust store is never used, and regenerating it would rebuild OpenJDK
+    regenerateCacerts = false;
   };
 in
 
diff --git a/pkgs/development/compilers/semeru-bin/jdk-linux.nix b/pkgs/development/compilers/semeru-bin/jdk-linux.nix
index 8044e7de8c6e..c16c21b760fd 100644
--- a/pkgs/development/compilers/semeru-bin/jdk-linux.nix
+++ b/pkgs/development/compilers/semeru-bin/jdk-linux.nix
@@ -2,7 +2,12 @@
 
 let
   sources = (lib.importJSON ./sources.json).openj9.linux;
-  common = opts: callPackage (import ./jdk-linux-base.nix opts) { };
+  common =
+    opts:
+    callPackage (import ./jdk-linux-base.nix opts) {
+      # TODO: drop once semeru is updated; OpenJ9 0.44 cannot start on glibc >= 2.41, so keytool cannot run.
+      regenerateCacerts = false;
+    };
 
 in
 # EOL = [ "This JDK/JRE version has reached End of Life." ];
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 8c2c1a728e67..429a46b5e372 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -13,6 +13,10 @@
   autoPatchelfHook,
   makeWrapper,
   setJavaClassPath,
+  cacert,
+  jre-generate-cacerts,
+  # regenerate lib/security/cacerts from cacert; needs a runnable keytool
+  regenerateCacerts ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   # minimum dependencies
   alsa-lib,
   fontconfig,
@@ -50,116 +54,135 @@ let
   providedCpuTypes = builtins.filter (arch: builtins.elem arch validCpuTypes) (
     builtins.attrNames sourcePerArch
   );
-  result = stdenv.mkDerivation {
-    pname =
-      if sourcePerArch.packageType == "jdk" then
-        "${name-prefix}-bin"
-      else
-        "${name-prefix}-${sourcePerArch.packageType}-bin";
-
-    version = sourcePerArch.${cpuName}.version or "unsupported";
-
-    srcs = [
-      (fetchurl {
-        inherit (sourcePerArch.${cpuName}) url sha256;
-      })
-    ]
-    ++ lib.optional (jmodsSourcePreArch != null) (fetchurl {
-      inherit (jmodsSourcePreArch.${cpuName}) url sha256;
-    });
-
-    sourceRoot = ".";
-
-    buildInputs = [
-      alsa-lib # libasound.so wanted by lib/libjsound.so
-      fontconfig
-      freetype
-      (lib.getLib stdenv.cc.cc) # libstdc++.so.6
-      libx11
-      libxext
-      libxi
-      libxrender
-      libxtst
-      zlib
-    ]
-    ++ lib.optional stdenv.hostPlatform.isAarch32 libffi;
-
-    nativeBuildInputs = [
-      autoPatchelfHook
-      makeWrapper
-    ];
-
-    # See: https://github.com/NixOS/patchelf/issues/10
-    dontStrip = 1;
-
-    installPhase = ''
-      # compatible semeru jdk
-      TARGET_SOURCE=$(find . -maxdepth 1 -type d ! -name "." ! -name "*jmods" -print -quit)
-
-      mv "$TARGET_SOURCE" $out
-
-      ${lib.optionalString (jmodsSourcePreArch != null) "mv */ $out/jmods"}
-
-      # jni.h expects jni_md.h to be in the header search path.
-      ln -s $out/include/linux/*_md.h $out/include/
-
-      # Remove some broken manpages.
-      # Only for 11 and earlier.
-      [ -e "$out/man/ja" ] && rm -r $out/man/ja*
-
-      # Remove embedded freetype to avoid problems like
-      # https://github.com/NixOS/nixpkgs/issues/57733
-      find "$out" -name 'libfreetype.so*' -delete
-
-      # Propagate the setJavaClassPath setup hook from the JDK so that
-      # any package that depends on the JDK has $CLASSPATH set up
-      # properly.
-      mkdir -p $out/nix-support
-      printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
-
-      # Set JAVA_HOME automatically.
-      cat <<EOF >> "$out/nix-support/setup-hook"
-      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
-      EOF
-
-      # We cannot use -exec since wrapProgram is a function but not a command.
-      #
-      # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
-      # breaks building OpenJDK (#114495).
-      for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
-        if patchelf --print-interpreter "$bin" &> /dev/null; then
-          wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
-        fi
-      done
-    '';
-
-    preFixup = ''
-      find "$out" -name libfontmanager.so -exec \
-        patchelf --add-needed libfontconfig.so {} \;
-    '';
-
-    # FIXME: use multiple outputs or return actual JRE package
-    passthru = {
-      jre = result;
-      home = result;
-    };
-
-    meta = {
-      license = with lib.licenses; [
-        gpl2
-        classpathException20
+  # only the JDK 8 tarball keeps its JRE under jre/
+  isJdk8 =
+    sourcePerArch.packageType == "jdk" && lib.versions.major sourcePerArch.${cpuName}.version == "8";
+  result = stdenv.mkDerivation (
+    {
+      pname =
+        if sourcePerArch.packageType == "jdk" then
+          "${name-prefix}-bin"
+        else
+          "${name-prefix}-${sourcePerArch.packageType}-bin";
+
+      version = sourcePerArch.${cpuName}.version or "unsupported";
+
+      srcs = [
+        (fetchurl {
+          inherit (sourcePerArch.${cpuName}) url sha256;
+        })
+      ]
+      ++ lib.optional (jmodsSourcePreArch != null) (fetchurl {
+        inherit (jmodsSourcePreArch.${cpuName}) url sha256;
+      });
+
+      sourceRoot = ".";
+
+      buildInputs = [
+        alsa-lib # libasound.so wanted by lib/libjsound.so
+        fontconfig
+        freetype
+        (lib.getLib stdenv.cc.cc) # libstdc++.so.6
+        libx11
+        libxext
+        libxi
+        libxrender
+        libxtst
+        zlib
+      ]
+      ++ lib.optional stdenv.hostPlatform.isAarch32 libffi;
+
+      nativeBuildInputs = [
+        autoPatchelfHook
+        makeWrapper
       ];
-      sourceProvenance = with lib.sourceTypes; [
-        binaryNativeCode
-        binaryBytecode
-      ];
-      description = "${brand-name}, prebuilt OpenJDK binary";
-      platforms = map (arch: arch + "-linux") providedCpuTypes; # some inherit jre.meta.platforms
-      maintainers = with lib.maintainers; [ taku0 ];
-      teams = [ lib.teams.java ];
-      inherit knownVulnerabilities;
-      mainProgram = "java";
-    };
-  };
+
+      # See: https://github.com/NixOS/patchelf/issues/10
+      dontStrip = 1;
+
+      installPhase = ''
+        # compatible semeru jdk
+        TARGET_SOURCE=$(find . -maxdepth 1 -type d ! -name "." ! -name "*jmods" -print -quit)
+
+        mv "$TARGET_SOURCE" $out
+
+        ${lib.optionalString (jmodsSourcePreArch != null) "mv */ $out/jmods"}
+
+        # jni.h expects jni_md.h to be in the header search path.
+        ln -s $out/include/linux/*_md.h $out/include/
+
+        # Remove some broken manpages.
+        # Only for 11 and earlier.
+        [ -e "$out/man/ja" ] && rm -r $out/man/ja*
+
+        # Remove embedded freetype to avoid problems like
+        # https://github.com/NixOS/nixpkgs/issues/57733
+        find "$out" -name 'libfreetype.so*' -delete
+
+        # Propagate the setJavaClassPath setup hook from the JDK so that
+        # any package that depends on the JDK has $CLASSPATH set up
+        # properly.
+        mkdir -p $out/nix-support
+        printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs
+
+        # Set JAVA_HOME automatically.
+        cat <<EOF >> "$out/nix-support/setup-hook"
+        if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
+        EOF
+
+        # We cannot use -exec since wrapProgram is a function but not a command.
+        #
+        # jspawnhelper is executed from JVM, so it doesn't need to wrap it, and it
+        # breaks building OpenJDK (#114495).
+        for bin in $( find "$out" -executable -type f -not -name jspawnhelper ); do
+          if patchelf --print-interpreter "$bin" &> /dev/null; then
+            wrapProgram "$bin" --prefix LD_LIBRARY_PATH : "${runtimeLibraryPath}"
+          fi
+        done
+      '';
+
+      preFixup = ''
+        find "$out" -name libfontmanager.so -exec \
+          patchelf --add-needed libfontconfig.so {} \;
+      '';
+
+      # FIXME: use multiple outputs or return actual JRE package
+      passthru = {
+        jre = result;
+        home = result;
+      };
+
+      meta = {
+        license = with lib.licenses; [
+          gpl2
+          classpathException20
+        ];
+        sourceProvenance = with lib.sourceTypes; [
+          binaryNativeCode
+          binaryBytecode
+        ];
+        description = "${brand-name}, prebuilt OpenJDK binary";
+        platforms = map (arch: arch + "-linux") providedCpuTypes; # some inherit jre.meta.platforms
+        maintainers = with lib.maintainers; [ taku0 ];
+        teams = [ lib.teams.java ];
+        inherit knownVulnerabilities;
+        mainProgram = "java";
+      };
+    }
+    // lib.optionalAttrs regenerateCacerts {
+      # keytool must already be patched when postFixup regenerates cacerts
+      dontAutoPatchelf = true;
+      # regenerate the bundled CA keystore from cacert, as openjdk/generic.nix does
+      postFixup = ''
+        autoPatchelf -- "$out"
+        pushd "$out/${lib.optionalString isJdk8 "jre/"}lib/security"
+        rm cacerts
+        JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+          ${jre-generate-cacerts} "$out/bin/keytool" ${cacert}/etc/ssl/certs/ca-bundle.crt
+        [ -s cacerts ] || { echo "failed to generate cacerts" >&2; exit 1; }
+        popd
+      '';
+    }
+  );
 in
 result
