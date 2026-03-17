From: "LunaFox" <awakenedredstone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ant: fix wrapper to not pass blank library path
Date: Tue, 17 Mar 2026 16:14:35 +0000
Message-ID: <500759.patch.97c99a946dac@nixpkgs.nixlore.dev>
In-Reply-To: <500759@nixpkgs.nixlore.dev>
References: <500759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500759/commits/97c99a946dac0816e925ada8ed6020c7f4509a42
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Java 25 seem to have changed behavior around empty paths, with it now being interpreted as `$HOME`. Previously, whatever the empty string resolved to, would fail ant's `exists` check, and so would be ignored, but with it now pointing to the user home, ant tries to use it as the library path.
---
 pkgs/by-name/an/ant/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index d008fc95e832..490faa1d12bb 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -66,9 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
 
-    exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \
-        -Dant.home=\$ANT_HOME -Dant.library.dir="\$ANT_LIB" \
-        org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \
+    if [ -n "\$ANT_LIB" ]; then
+        ANT_LIB_ARG="-Dant.library.dir=\$ANT_LIB"
+    fi
+
+    exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \\
+        -Dant.home=\$ANT_HOME \''${ANT_LIB_ARG:+"\$ANT_LIB_ARG"} \\
+        org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \\
         -cp "\$CLASSPATH" "\$@"
     EOF
 
