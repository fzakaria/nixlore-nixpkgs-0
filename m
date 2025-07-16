From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] copyDesktopItems: move to by-name
Date: Wed, 16 Jul 2025 20:24:32 +0000
Message-ID: <425903.patch.e2681f556b27@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/e2681f556b272488acae1cc562c4e1e6543c3920
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/copy-desktop-items.sh         | 43 -------------------
 pkgs/by-name/co/copyDesktopItems/hook.sh      | 43 +++++++++++++++++++
 pkgs/by-name/co/copyDesktopItems/package.nix  |  3 ++
 pkgs/top-level/all-packages.nix               |  4 --
 4 files changed, 46 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/copy-desktop-items.sh
 create mode 100644 pkgs/by-name/co/copyDesktopItems/hook.sh
 create mode 100644 pkgs/by-name/co/copyDesktopItems/package.nix

diff --git a/pkgs/build-support/setup-hooks/copy-desktop-items.sh b/pkgs/build-support/setup-hooks/copy-desktop-items.sh
deleted file mode 100644
index 313ebc980344..000000000000
--- a/pkgs/build-support/setup-hooks/copy-desktop-items.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-# shellcheck shell=bash
-
-# Setup hook that installs specified desktop items.
-#
-# Example usage in a derivation:
-#
-#   { …, makeDesktopItem, copyDesktopItems, … }:
-#
-#   let desktopItem = makeDesktopItem { … }; in
-#   stdenv.mkDerivation {
-#     …
-#     nativeBuildInputs = [ copyDesktopItems ];
-#
-#     desktopItems =  [ desktopItem ];
-#     …
-#   }
-#
-# This hook will copy files which are either given by full path
-# or all '*.desktop' files placed inside the 'share/applications'
-# folder of each `desktopItems` argument.
-
-postInstallHooks+=(copyDesktopItems)
-
-copyDesktopItems() {
-    if [ "${dontCopyDesktopItems-}" = 1 ]; then return; fi
-
-    if [ -z "$desktopItems" ]; then
-        return
-    fi
-
-    applications="${!outputBin}/share/applications"
-    for desktopItem in $desktopItems; do
-        if [[ -f "$desktopItem" ]]; then
-            echo "Copying '$desktopItem' into '${applications}'"
-            install -D -m 444 -t "${applications}" "$desktopItem"
-        else
-            for f in "$desktopItem"/share/applications/*.desktop; do
-                echo "Copying '$f' into '${applications}'"
-                install -D -m 444 -t "${applications}" "$f"
-            done
-        fi
-    done
-}
diff --git a/pkgs/by-name/co/copyDesktopItems/hook.sh b/pkgs/by-name/co/copyDesktopItems/hook.sh
new file mode 100644
index 000000000000..313ebc980344
--- /dev/null
+++ b/pkgs/by-name/co/copyDesktopItems/hook.sh
@@ -0,0 +1,43 @@
+# shellcheck shell=bash
+
+# Setup hook that installs specified desktop items.
+#
+# Example usage in a derivation:
+#
+#   { …, makeDesktopItem, copyDesktopItems, … }:
+#
+#   let desktopItem = makeDesktopItem { … }; in
+#   stdenv.mkDerivation {
+#     …
+#     nativeBuildInputs = [ copyDesktopItems ];
+#
+#     desktopItems =  [ desktopItem ];
+#     …
+#   }
+#
+# This hook will copy files which are either given by full path
+# or all '*.desktop' files placed inside the 'share/applications'
+# folder of each `desktopItems` argument.
+
+postInstallHooks+=(copyDesktopItems)
+
+copyDesktopItems() {
+    if [ "${dontCopyDesktopItems-}" = 1 ]; then return; fi
+
+    if [ -z "$desktopItems" ]; then
+        return
+    fi
+
+    applications="${!outputBin}/share/applications"
+    for desktopItem in $desktopItems; do
+        if [[ -f "$desktopItem" ]]; then
+            echo "Copying '$desktopItem' into '${applications}'"
+            install -D -m 444 -t "${applications}" "$desktopItem"
+        else
+            for f in "$desktopItem"/share/applications/*.desktop; do
+                echo "Copying '$f' into '${applications}'"
+                install -D -m 444 -t "${applications}" "$f"
+            done
+        fi
+    done
+}
diff --git a/pkgs/by-name/co/copyDesktopItems/package.nix b/pkgs/by-name/co/copyDesktopItems/package.nix
new file mode 100644
index 000000000000..b185e5eb846c
--- /dev/null
+++ b/pkgs/by-name/co/copyDesktopItems/package.nix
@@ -0,0 +1,3 @@
+{ makeSetupHook }:
+
+makeSetupHook { name = "copy-desktop-items-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a51e7369d28..5991df9b36fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -667,10 +667,6 @@ with pkgs;
       inherit url;
     };
 
-  copyDesktopItems = makeSetupHook {
-    name = "copy-desktop-items-hook";
-  } ../build-support/setup-hooks/copy-desktop-items.sh;
-
   makeDesktopItem = callPackage ../build-support/make-desktopitem { };
 
   copyPkgconfigItems = makeSetupHook {
