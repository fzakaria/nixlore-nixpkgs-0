From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] updateAutotoolsGnuConfigScriptsHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:28 +0000
Message-ID: <425903.patch.d9331a641312@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/d9331a641312b3b0c3e1df519c0481c8ed14e357
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../update-autotools-gnu-config-scripts.sh           | 12 ------------
 .../updateAutotoolsGnuConfigScriptsHook/package.nix  |  7 +++++++
 .../update-autotools-gnu-config-scripts.sh           | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  7 -------
 4 files changed, 19 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
 create mode 100644 pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix
 create mode 100644 pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/update-autotools-gnu-config-scripts.sh

diff --git a/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh b/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
deleted file mode 100644
index 0c5e1a81c7af..000000000000
--- a/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-appendToVar preConfigurePhases updateAutotoolsGnuConfigScriptsPhase
-
-updateAutotoolsGnuConfigScriptsPhase() {
-    if [ -n "${dontUpdateAutotoolsGnuConfigScripts-}" ]; then return; fi
-
-    for script in config.sub config.guess; do
-        for f in $(find . -type f -name "$script"); do
-            echo "Updating Autotools / GNU config script to a newer upstream version: $f"
-            cp -f "@gnu_config@/$script" "$f"
-        done
-    done
-}
diff --git a/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix b/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix
new file mode 100644
index 000000000000..647242f99f99
--- /dev/null
+++ b/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/package.nix
@@ -0,0 +1,7 @@
+{ makeSetupHook, gnu-config }:
+makeSetupHook {
+  name = "update-autotools-gnu-config-scripts-hook";
+  substitutions = {
+    gnu_config = gnu-config;
+  };
+} ./update-autotools-gnu-config-scripts.sh
diff --git a/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/update-autotools-gnu-config-scripts.sh b/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/update-autotools-gnu-config-scripts.sh
new file mode 100644
index 000000000000..0c5e1a81c7af
--- /dev/null
+++ b/pkgs/by-name/up/updateAutotoolsGnuConfigScriptsHook/update-autotools-gnu-config-scripts.sh
@@ -0,0 +1,12 @@
+appendToVar preConfigurePhases updateAutotoolsGnuConfigScriptsPhase
+
+updateAutotoolsGnuConfigScriptsPhase() {
+    if [ -n "${dontUpdateAutotoolsGnuConfigScripts-}" ]; then return; fi
+
+    for script in config.sub config.guess; do
+        for f in $(find . -type f -name "$script"); do
+            echo "Updating Autotools / GNU config script to a newer upstream version: $f"
+            cp -f "@gnu_config@/$script" "$f"
+        done
+    done
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76e109759eb1..9a37afb1332f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -267,13 +267,6 @@ with pkgs;
   # ValueError: ZIP does not support timestamps before 1980
   ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
 
-  updateAutotoolsGnuConfigScriptsHook = makeSetupHook {
-    name = "update-autotools-gnu-config-scripts-hook";
-    substitutions = {
-      gnu_config = gnu-config;
-    };
-  } ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
-
   gogUnpackHook = makeSetupHook {
     name = "gog-unpack-hook";
     propagatedBuildInputs = [
