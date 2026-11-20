From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zxing: use makeWrapper and substitute instead of substituteAll
Date: Fri, 20 Nov 2026 00:02:08 +0000
Message-ID: <590673.patch.63568f022112@nixpkgs.nixlore.dev>
In-Reply-To: <590673@nixpkgs.nixlore.dev>
References: <590673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590673/commits/63568f022112cbaf47834379046d08848ce47bcd
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The replacement of @jre@ was broken by enabling structuredAttrs in 344a62e67647057f268757bc91c91ef0fb63f529.
---
 pkgs/by-name/zx/zxing/java-zxing.sh           |  3 --
 pkgs/by-name/zx/zxing/package.nix             | 32 +++++++++++++------
 .../by-name/zx/zxing/zxing-cmdline-encoder.sh |  3 --
 pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh |  3 --
 pkgs/by-name/zx/zxing/zxing-gui-runner.sh     |  3 --
 5 files changed, 22 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/zx/zxing/java-zxing.sh
 delete mode 100644 pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh
 delete mode 100644 pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh
 delete mode 100644 pkgs/by-name/zx/zxing/zxing-gui-runner.sh

diff --git a/pkgs/by-name/zx/zxing/java-zxing.sh b/pkgs/by-name/zx/zxing/java-zxing.sh
deleted file mode 100644
index a5660621ea5e..000000000000
--- a/pkgs/by-name/zx/zxing/java-zxing.sh
+++ /dev/null
@@ -1,3 +0,0 @@
-#! /bin/sh
-
-@jre@/bin/java -cp @out@/lib/java/javase-@version@-jar-with-dependencies.jar "$@"
diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
index 2c2aeeb3c8a2..b4b1409f11cf 100644
--- a/pkgs/by-name/zx/zxing/package.nix
+++ b/pkgs/by-name/zx/zxing/package.nix
@@ -3,14 +3,13 @@
   maven,
   fetchFromGitHub,
   jre,
+  makeWrapper,
 }:
 
 maven.buildMavenPackage rec {
   pname = "zxing";
   version = "3.5.4";
 
-  inherit jre;
-
   src = fetchFromGitHub {
     owner = "zxing";
     repo = "zxing";
@@ -22,19 +21,32 @@ maven.buildMavenPackage rec {
 
   sourceRoot = "${src.name}/javase";
 
+  nativeBuildInputs = [ makeWrapper ];
+
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z compile assembly:single";
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/lib/java" "$out/bin"
-    cp "target/javase-${version}-jar-with-dependencies.jar" "$out/lib/java"
-    for source in "${./java-zxing.sh}" "${./zxing-cmdline-encoder.sh}" "${./zxing-cmdline-runner.sh}" "${./zxing-gui-runner.sh}" "${./zxing.sh}"; do
-        target="''${source#*-}"
-        target="$out/bin/''${target%.sh}"
-        substituteAll "$source" "$target"
-        chmod a+x "$target"
-    done
+    local -r jar="javase-${version}-jar-with-dependencies.jar"
+    local -r libs="$out/lib/java"
+    local -r java="$out/bin/java-zxing"
+    local -r zxing="$out/bin/zxing"
+
+    wrapJava () {
+        makeWrapper "$java" "$out/bin/zxing-$1" --add-flag "com.google.zxing.client.j2se.$2"
+    }
+
+    install -Dt "$libs" "target/$jar"
+
+    makeWrapper "${lib.getExe jre}" "$java" --add-flags "-cp $libs/$jar"
+
+    wrapJava cmdline-encoder CommandLineEncoder
+    wrapJava cmdline-runner CommandLineRunner
+    wrapJava gui-runner GUIRunner
+
+    substitute "${./zxing.sh}" "$zxing" --subst-var out
+    chmod +x "$zxing"
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh b/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh
deleted file mode 100644
index 29795971029b..000000000000
--- a/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh
+++ /dev/null
@@ -1,3 +0,0 @@
-#! /bin/sh
-
-@out@/bin/java-zxing com.google.zxing.client.j2se.CommandLineEncoder "$@"
diff --git a/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh b/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh
deleted file mode 100644
index f2ec839e69c1..000000000000
--- a/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh
+++ /dev/null
@@ -1,3 +0,0 @@
-#! /bin/sh
-
-@out@/bin/java-zxing com.google.zxing.client.j2se.CommandLineRunner "$@"
diff --git a/pkgs/by-name/zx/zxing/zxing-gui-runner.sh b/pkgs/by-name/zx/zxing/zxing-gui-runner.sh
deleted file mode 100644
index 69b81b5f8991..000000000000
--- a/pkgs/by-name/zx/zxing/zxing-gui-runner.sh
+++ /dev/null
@@ -1,3 +0,0 @@
-#! /bin/sh
-
-@out@/bin/java-zxing com.google.zxing.client.j2se.GUIRunner "$@"
