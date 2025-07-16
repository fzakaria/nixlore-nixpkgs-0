From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] dieHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:30 +0000
Message-ID: <425903.patch.ca8351efbbce@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/ca8351efbbcee4bae184d32150dc9a45d8ccbf57
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/die.sh | 21 ---------------------
 pkgs/by-name/di/dieHook/hook.sh       | 21 +++++++++++++++++++++
 pkgs/by-name/di/dieHook/package.nix   |  3 +++
 pkgs/top-level/all-packages.nix       |  4 ----
 4 files changed, 24 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/die.sh
 create mode 100644 pkgs/by-name/di/dieHook/hook.sh
 create mode 100644 pkgs/by-name/di/dieHook/package.nix

diff --git a/pkgs/build-support/setup-hooks/die.sh b/pkgs/build-support/setup-hooks/die.sh
deleted file mode 100644
index 0db41e030f4c..000000000000
--- a/pkgs/build-support/setup-hooks/die.sh
+++ /dev/null
@@ -1,21 +0,0 @@
-# Exit with backtrace and error message
-#
-# Usage: die "Error message"
-die() {
-    # Let us be a little sloppy with errors, because otherwise the final
-    # invocation of `caller` below will cause the script to exit.
-    set +e
-
-    # Print our error message
-    printf "\nBuilder called die: %b\n" "$*"
-    printf "Backtrace:\n"
-
-    # Print a backtrace.
-    local frame=0
-    while caller $frame; do
-        ((frame++));
-    done
-    printf "\n"
-
-    exit 1
-}
diff --git a/pkgs/by-name/di/dieHook/hook.sh b/pkgs/by-name/di/dieHook/hook.sh
new file mode 100644
index 000000000000..0db41e030f4c
--- /dev/null
+++ b/pkgs/by-name/di/dieHook/hook.sh
@@ -0,0 +1,21 @@
+# Exit with backtrace and error message
+#
+# Usage: die "Error message"
+die() {
+    # Let us be a little sloppy with errors, because otherwise the final
+    # invocation of `caller` below will cause the script to exit.
+    set +e
+
+    # Print our error message
+    printf "\nBuilder called die: %b\n" "$*"
+    printf "Backtrace:\n"
+
+    # Print a backtrace.
+    local frame=0
+    while caller $frame; do
+        ((frame++));
+    done
+    printf "\n"
+
+    exit 1
+}
diff --git a/pkgs/by-name/di/dieHook/package.nix b/pkgs/by-name/di/dieHook/package.nix
new file mode 100644
index 000000000000..df5a2bc0fbe9
--- /dev/null
+++ b/pkgs/by-name/di/dieHook/package.nix
@@ -0,0 +1,3 @@
+{ makeSetupHook }:
+
+makeSetupHook { name = "die-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 588ef4cce244..1777de8f5a69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -373,10 +373,6 @@ with pkgs;
 
   diffPlugins = (callPackage ../build-support/plugins.nix { }).diffPlugins;
 
-  dieHook = makeSetupHook {
-    name = "die-hook";
-  } ../build-support/setup-hooks/die.sh;
-
   digitalbitbox = libsForQt5.callPackage ../applications/misc/digitalbitbox {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
