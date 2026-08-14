From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ammonite: require Java 11 or newer
Date: Fri, 14 Aug 2026 21:04:41 +0000
Message-ID: <552781.patch.3e7f7b6ecd45@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/3e7f7b6ecd45cea554d6fb87626b9fddbb606f6c
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ammonite.AmmoniteMain is class-file 55, so an older jre failed the install
check with UnsupportedClassVersionError buried in a build log rather than
saying why.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 74 +++++++++++----------
 1 file changed, 40 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index c3168b49f41e..7452fe23d861 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -47,40 +47,46 @@ let
 
       dontUnpack = true;
 
-      installPhase = ''
-        install -Dm755 $src $out/bin/amm
-
-        # Upstream ships a .bat/.sh polyglot with no interpreter directive, so
-        # without this execve gives ENOEXEC to every caller that does not retry
-        # under /bin/sh the way a shell does. patchShebangs pins it afterwards.
-        sed -i '1i #!/bin/sh' $out/bin/amm
-
-        # The launcher prefers $JAVA_HOME over its own default, so both branches
-        # have to be pinned; patching only the default leaves `override { jre = ...; }`
-        # with no effect in any shell that sets JAVA_HOME. sed rather than
-        # substituteInPlace because the launcher has a jar appended to it.
-        sed -i \
-          -e 's|JAVACMD="java"|JAVACMD="${jre}/bin/java"|' \
-          -e 's|JAVACMD="$JAVA_HOME/bin/java"|JAVACMD="${jre}/bin/java"|' \
-          $out/bin/amm
-
-        # sed is silent when it matches nothing, which is how the JAVA_HOME
-        # branch went unpatched in the first place.
-        if grep -qa 'JAVACMD="$JAVA_HOME/bin/java"' $out/bin/amm; then
-          echo "the amm launcher still prefers JAVA_HOME; the substitution missed" >&2
-          exit 1
-        fi
-
-        # Hand the same jre to whatever the repl spawns. makeWrapper is not an
-        # option here: the launcher passes itself as the classpath with -cp "$0",
-        # so a wrapper that changes $0 breaks it.
-        sed -i "/^exec /i export JAVA_HOME=\"${jre.home}\"\nexport PATH=\"${lib.makeBinPath [ jre ]}\''${PATH:+:\$PATH}\"" $out/bin/amm
-
-        if ! grep -qa "^export JAVA_HOME=" $out/bin/amm; then
-          echo "failed to insert the environment ahead of exec" >&2
-          exit 1
-        fi
-      '';
+      # ammonite.AmmoniteMain is class-file 55, so an older jre fails the install
+      # check below with UnsupportedClassVersionError rather than anything useful
+      installPhase =
+        assert lib.assertMsg (lib.versionAtLeast jre.version "11.0.0") ''
+          ammonite requires Java 11 or newer, but ${jre.name} is ${jre.version}
+        '';
+        ''
+          install -Dm755 $src $out/bin/amm
+
+          # Upstream ships a .bat/.sh polyglot with no interpreter directive, so
+          # without this execve gives ENOEXEC to every caller that does not retry
+          # under /bin/sh the way a shell does. patchShebangs pins it afterwards.
+          sed -i '1i #!/bin/sh' $out/bin/amm
+
+          # The launcher prefers $JAVA_HOME over its own default, so both branches
+          # have to be pinned; patching only the default leaves `override { jre = ...; }`
+          # with no effect in any shell that sets JAVA_HOME. sed rather than
+          # substituteInPlace because the launcher has a jar appended to it.
+          sed -i \
+            -e 's|JAVACMD="java"|JAVACMD="${jre}/bin/java"|' \
+            -e 's|JAVACMD="$JAVA_HOME/bin/java"|JAVACMD="${jre}/bin/java"|' \
+            $out/bin/amm
+
+          # sed is silent when it matches nothing, which is how the JAVA_HOME
+          # branch went unpatched in the first place.
+          if grep -qa 'JAVACMD="$JAVA_HOME/bin/java"' $out/bin/amm; then
+            echo "the amm launcher still prefers JAVA_HOME; the substitution missed" >&2
+            exit 1
+          fi
+
+          # Hand the same jre to whatever the repl spawns. makeWrapper is not an
+          # option here: the launcher passes itself as the classpath with -cp "$0",
+          # so a wrapper that changes $0 breaks it.
+          sed -i "/^exec /i export JAVA_HOME=\"${jre.home}\"\nexport PATH=\"${lib.makeBinPath [ jre ]}\''${PATH:+:\$PATH}\"" $out/bin/amm
+
+          if ! grep -qa "^export JAVA_HOME=" $out/bin/amm; then
+            echo "failed to insert the environment ahead of exec" >&2
+            exit 1
+          fi
+        '';
 
       passthru = {
 
