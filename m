From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ammonite: pin the packaged jre
Date: Fri, 14 Aug 2026 21:04:34 +0000
Message-ID: <552781.patch.8d07bd18ab61@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/8d07bd18ab61b189087fd56cf1307658a7166b9f
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher picks $JAVA_HOME over its own default when set, and only the
default was being patched, so `override { jre = ... }` had no effect in any
shell that exports JAVA_HOME - which is most of them. Ammonite 3 needs
Java 11, so on an older JAVA_HOME it crashed in the launcher instead.

sed rather than substituteInPlace because the launcher carries an appended
jar, and null bytes make substituteInPlace refuse the file. Since sed is
silent when it matches nothing, which is how this went unnoticed, the
result is checked.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 0e6857095a22..a0aa745393c5 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -30,7 +30,22 @@ let
 
       installPhase = ''
         install -Dm755 $src $out/bin/amm
-        sed -i '0,/java/{s|java|${jre}/bin/java|}' $out/bin/amm
+
+        # The launcher prefers $JAVA_HOME over its own default, so both branches
+        # have to be pinned; patching only the default leaves `override { jre = ...; }`
+        # with no effect in any shell that sets JAVA_HOME. sed rather than
+        # substituteInPlace because the launcher has a jar appended to it.
+        sed -i \
+          -e 's|JAVACMD="java"|JAVACMD="${jre}/bin/java"|' \
+          -e 's|JAVACMD="$JAVA_HOME/bin/java"|JAVACMD="${jre}/bin/java"|' \
+          $out/bin/amm
+
+        # sed is silent when it matches nothing, which is how the JAVA_HOME
+        # branch went unpatched in the first place.
+        if grep -qa 'JAVACMD="$JAVA_HOME/bin/java"' $out/bin/amm; then
+          echo "the amm launcher still prefers JAVA_HOME; the substitution missed" >&2
+          exit 1
+        fi
       ''
       + lib.optionalString disableRemoteLogging ''
         sed -i "0,/ammonite.Main/{s|ammonite.Main'|ammonite.Main' --no-remote-logging|}" $out/bin/amm
