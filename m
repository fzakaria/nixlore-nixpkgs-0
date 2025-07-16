From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] setJavaClassPath: move to by-name
Date: Wed, 16 Jul 2025 20:24:36 +0000
Message-ID: <425903.patch.6fbacc6cc86e@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/6fbacc6cc86e18b6618109c158314d0947fdf88d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/set-java-classpath.sh | 13 -------------
 pkgs/by-name/se/setJavaClassPath/hook.sh            | 13 +++++++++++++
 pkgs/by-name/se/setJavaClassPath/package.nix        |  3 +++
 pkgs/top-level/all-packages.nix                     |  4 ----
 4 files changed, 16 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/set-java-classpath.sh
 create mode 100644 pkgs/by-name/se/setJavaClassPath/hook.sh
 create mode 100644 pkgs/by-name/se/setJavaClassPath/package.nix

diff --git a/pkgs/build-support/setup-hooks/set-java-classpath.sh b/pkgs/build-support/setup-hooks/set-java-classpath.sh
deleted file mode 100644
index 445fa56d61de..000000000000
--- a/pkgs/build-support/setup-hooks/set-java-classpath.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-# This setup hook adds every JAR in the share/java subdirectories of
-# the build inputs to $CLASSPATH.
-
-export CLASSPATH
-
-addPkgToClassPath () {
-    local jar
-    for jar in $1/share/java/*.jar; do
-        export CLASSPATH=''${CLASSPATH-}''${CLASSPATH:+:}''${jar}
-    done
-}
-
-addEnvHooks "$targetOffset" addPkgToClassPath
diff --git a/pkgs/by-name/se/setJavaClassPath/hook.sh b/pkgs/by-name/se/setJavaClassPath/hook.sh
new file mode 100644
index 000000000000..445fa56d61de
--- /dev/null
+++ b/pkgs/by-name/se/setJavaClassPath/hook.sh
@@ -0,0 +1,13 @@
+# This setup hook adds every JAR in the share/java subdirectories of
+# the build inputs to $CLASSPATH.
+
+export CLASSPATH
+
+addPkgToClassPath () {
+    local jar
+    for jar in $1/share/java/*.jar; do
+        export CLASSPATH=''${CLASSPATH-}''${CLASSPATH:+:}''${jar}
+    done
+}
+
+addEnvHooks "$targetOffset" addPkgToClassPath
diff --git a/pkgs/by-name/se/setJavaClassPath/package.nix b/pkgs/by-name/se/setJavaClassPath/package.nix
new file mode 100644
index 000000000000..a8fe4433fa1c
--- /dev/null
+++ b/pkgs/by-name/se/setJavaClassPath/package.nix
@@ -0,0 +1,3 @@
+{ makeSetupHook }:
+
+makeSetupHook { name = "set-java-classpath-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdb943a5d0d3..f4cd9d42cc99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -794,10 +794,6 @@ with pkgs;
 
   inherit (lib.systems) platforms;
 
-  setJavaClassPath = makeSetupHook {
-    name = "set-java-classpath-hook";
-  } ../build-support/setup-hooks/set-java-classpath.sh;
-
   fixDarwinDylibNames = makeSetupHook {
     name = "fix-darwin-dylib-names-hook";
     substitutions = { inherit (darwin.binutils) targetPrefix; };
