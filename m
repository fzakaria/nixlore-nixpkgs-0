From: "gkaganov" <a@a.a>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antlr: respect JAVA_HOME
Date: Mon, 06 Apr 2026 20:30:59 +0000
Message-ID: <507371.patch.ca3b6b1ea840@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371/commits/ca3b6b1ea840c208ff70edaabe98ba55753730e5
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md         | 2 ++
 pkgs/development/tools/parsing/antlr/3.4.nix | 3 ++-
 pkgs/development/tools/parsing/antlr/3.5.nix | 3 ++-
 pkgs/development/tools/parsing/antlr/4.nix   | 9 ++++++---
 4 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 2e5d9f73d444..8749edf19353 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -149,6 +149,8 @@
 
 - `iroh` has been removed and split up into `iroh-dns-server` and `iroh-relay`.
 
+- `antlr` now respects `JAVA_HOME`. As it is built with jdk11, it will fail if `JAVA_HOME` points to jdk8. You can unset `JAVA_HOME` (e.g. `env -u JAVA_HOME antlr`) or override `jre` / `installPhase`.
+
 - the `xorg` package set has been deprecated, packages have moved to the top level.
 
 - `python3Packages.pygame` has been been renamed to `python3Packages.pygame-original`, the attribute `python3Packages.pygame` will from python 3.14 default to the more actively maintained `python3Packages.pygame-ce`
diff --git a/pkgs/development/tools/parsing/antlr/3.4.nix b/pkgs/development/tools/parsing/antlr/3.4.nix
index 8406695bbce0..eba8bacbafad 100644
--- a/pkgs/development/tools/parsing/antlr/3.4.nix
+++ b/pkgs/development/tools/parsing/antlr/3.4.nix
@@ -20,7 +20,8 @@ stdenv.mkDerivation rec {
     cp "$src" "$out/lib/antlr/antlr-${version}-complete.jar"
 
     echo "#! ${stdenv.shell}" >> "$out/bin/antlr"
-    echo "'${jre}/bin/java' -cp '$out/lib/antlr/antlr-${version}-complete.jar' -Xms200M -Xmx400M org.antlr.Tool \"\$@\"" >> "$out/bin/antlr"
+    echo "if [ -n \"\$JAVA_HOME\" ]; then JAVA_BIN=\"\$JAVA_HOME/bin/java\"; else JAVA_BIN=\"${jre}/bin/java\"; fi" >> "$out/bin/antlr"
+    echo "\"\$JAVA_BIN\" -cp '$out/lib/antlr/antlr-${version}-complete.jar' -Xms200M -Xmx400M org.antlr.Tool \"\$@\"" >> "$out/bin/antlr"
 
     chmod a+x "$out/bin/antlr"
     ln -s "$out/bin/antlr"{,3}
diff --git a/pkgs/development/tools/parsing/antlr/3.5.nix b/pkgs/development/tools/parsing/antlr/3.5.nix
index 390c03f9c32b..e45864d990bc 100644
--- a/pkgs/development/tools/parsing/antlr/3.5.nix
+++ b/pkgs/development/tools/parsing/antlr/3.5.nix
@@ -34,7 +34,8 @@ stdenv.mkDerivation rec {
     cp runtime/Cpp/include/* $out/include/
 
     echo "#! ${stdenv.shell}" >> "$out/bin/antlr"
-    echo "'${jre}/bin/java' -cp '$out/lib/antlr/antlr-${version}-complete.jar' -Xms200M -Xmx400M org.antlr.Tool \"\$@\"" >> "$out/bin/antlr"
+    echo "if [ -n \"\$JAVA_HOME\" ]; then JAVA_BIN=\"\$JAVA_HOME/bin/java\"; else JAVA_BIN=\"${jre}/bin/java\"; fi" >> "$out/bin/antlr"
+    echo "\"\$JAVA_BIN\" -cp '$out/lib/antlr/antlr-${version}-complete.jar' -Xms200M -Xmx400M org.antlr.Tool \"\$@\"" >> "$out/bin/antlr"
 
     chmod a+x "$out/bin/antlr"
     ln -s "$out/bin/antlr"{,3}
diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 366c0d4b3502..69078428670c 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -50,13 +50,16 @@ let
           ln -s "$src" "$out/share/java/antlr-${version}-complete.jar"
 
           echo "#! ${stdenv.shell}" >> "$out/bin/antlr"
-          echo "'${jre}/bin/java' -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' -Xmx500M org.antlr.v4.Tool \"\$@\"" >> "$out/bin/antlr"
+          echo "if [ -n \"\$JAVA_HOME\" ]; then JAVA_BIN=\"\$JAVA_HOME/bin/java\"; else JAVA_BIN=\"${jre}/bin/java\"; fi" >> "$out/bin/antlr"
+          echo "\"\$JAVA_BIN\" -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' -Xmx500M org.antlr.v4.Tool \"\$@\"" >> "$out/bin/antlr"
 
           echo "#! ${stdenv.shell}" >> "$out/bin/antlr-parse"
-          echo "'${jre}/bin/java' -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' -Xmx500M org.antlr.v4.gui.Interpreter \"\$@\"" >> "$out/bin/antlr-parse"
+          echo "if [ -n \"\$JAVA_HOME\" ]; then JAVA_BIN=\"\$JAVA_HOME/bin/java\"; else JAVA_BIN=\"${jre}/bin/java\"; fi" >> "$out/bin/antlr-parse"
+          echo "\"\$JAVA_BIN\" -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' -Xmx500M org.antlr.v4.gui.Interpreter \"\$@\"" >> "$out/bin/antlr-parse"
 
           echo "#! ${stdenv.shell}" >> "$out/bin/grun"
-          echo "'${jre}/bin/java' -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' org.antlr.v4.gui.TestRig \"\$@\"" >> "$out/bin/grun"
+          echo "if [ -n \"\$JAVA_HOME\" ]; then JAVA_BIN=\"\$JAVA_HOME/bin/java\"; else JAVA_BIN=\"${jre}/bin/java\"; fi" >> "$out/bin/grun"
+          echo "\"\$JAVA_BIN\" -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' org.antlr.v4.gui.TestRig \"\$@\"" >> "$out/bin/grun"
 
           chmod a+x "$out/bin/antlr" "$out/bin/antlr-parse" "$out/bin/grun"
           ln -s "$out/bin/antlr"{,4}
