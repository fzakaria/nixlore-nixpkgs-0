From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] copyPkgconfigItems: move to by-name
Date: Wed, 16 Jul 2025 20:24:33 +0000
Message-ID: <425903.patch.a01cff7eb815@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/a01cff7eb815924ce2ca349f7f40672a39d94b3c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/copy-pkgconfig-items.sh       | 46 -------------------
 pkgs/by-name/co/copyPkgconfigItems/hook.sh    | 46 +++++++++++++++++++
 .../by-name/co/copyPkgconfigItems/package.nix |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 4 files changed, 47 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
 create mode 100644 pkgs/by-name/co/copyPkgconfigItems/hook.sh
 create mode 100644 pkgs/by-name/co/copyPkgconfigItems/package.nix

diff --git a/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh b/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
deleted file mode 100644
index 8c04ec9b5f0e..000000000000
--- a/pkgs/build-support/setup-hooks/copy-pkgconfig-items.sh
+++ /dev/null
@@ -1,46 +0,0 @@
-# shellcheck shell=bash
-
-# Setup hook that installs specified pkgconfig items.
-#
-# Example usage in a derivation:
-#
-#   { …, makePkgconfigItem, copyPkgconfigItems, … }:
-#
-#   let pkgconfigItem = makePkgconfigItem { … }; in
-#   stdenv.mkDerivation {
-#     …
-#     nativeBuildInputs = [ copyPkgconfigItems ];
-#
-#     pkgconfigItems =  [ pkgconfigItem ];
-#     …
-#   }
-#
-# This hook will copy files which are either given by full path
-# or all '*.pc' files placed inside the 'lib/pkgconfig'
-# folder of each `pkgconfigItems` argument.
-
-postInstallHooks+=(copyPkgconfigItems)
-
-copyPkgconfigItems() {
-    if [ "${dontCopyPkgconfigItems-}" = 1 ]; then return; fi
-
-    if [ -z "$pkgconfigItems" ]; then
-        return
-    fi
-
-    pkgconfigdir="${!outputDev}/lib/pkgconfig"
-    for pkgconfigItem in $pkgconfigItems; do
-        if [[ -f "$pkgconfigItem" ]]; then
-            substituteAllInPlace "$pkgconfigItem"
-            echo "Copying '$pkgconfigItem' into '${pkgconfigdir}'"
-            install -D -m 444 -t "${pkgconfigdir}" "$pkgconfigItem"
-            substituteAllInPlace "${pkgconfigdir}"/*
-        else
-            for f in "$pkgconfigItem"/lib/pkgconfig/*.pc; do
-                echo "Copying '$f' into '${pkgconfigdir}'"
-                install -D -m 444 -t "${pkgconfigdir}" "$f"
-                substituteAllInPlace "${pkgconfigdir}"/*
-            done
-        fi
-    done
-}
diff --git a/pkgs/by-name/co/copyPkgconfigItems/hook.sh b/pkgs/by-name/co/copyPkgconfigItems/hook.sh
new file mode 100644
index 000000000000..8c04ec9b5f0e
--- /dev/null
+++ b/pkgs/by-name/co/copyPkgconfigItems/hook.sh
@@ -0,0 +1,46 @@
+# shellcheck shell=bash
+
+# Setup hook that installs specified pkgconfig items.
+#
+# Example usage in a derivation:
+#
+#   { …, makePkgconfigItem, copyPkgconfigItems, … }:
+#
+#   let pkgconfigItem = makePkgconfigItem { … }; in
+#   stdenv.mkDerivation {
+#     …
+#     nativeBuildInputs = [ copyPkgconfigItems ];
+#
+#     pkgconfigItems =  [ pkgconfigItem ];
+#     …
+#   }
+#
+# This hook will copy files which are either given by full path
+# or all '*.pc' files placed inside the 'lib/pkgconfig'
+# folder of each `pkgconfigItems` argument.
+
+postInstallHooks+=(copyPkgconfigItems)
+
+copyPkgconfigItems() {
+    if [ "${dontCopyPkgconfigItems-}" = 1 ]; then return; fi
+
+    if [ -z "$pkgconfigItems" ]; then
+        return
+    fi
+
+    pkgconfigdir="${!outputDev}/lib/pkgconfig"
+    for pkgconfigItem in $pkgconfigItems; do
+        if [[ -f "$pkgconfigItem" ]]; then
+            substituteAllInPlace "$pkgconfigItem"
+            echo "Copying '$pkgconfigItem' into '${pkgconfigdir}'"
+            install -D -m 444 -t "${pkgconfigdir}" "$pkgconfigItem"
+            substituteAllInPlace "${pkgconfigdir}"/*
+        else
+            for f in "$pkgconfigItem"/lib/pkgconfig/*.pc; do
+                echo "Copying '$f' into '${pkgconfigdir}'"
+                install -D -m 444 -t "${pkgconfigdir}" "$f"
+                substituteAllInPlace "${pkgconfigdir}"/*
+            done
+        fi
+    done
+}
diff --git a/pkgs/by-name/co/copyPkgconfigItems/package.nix b/pkgs/by-name/co/copyPkgconfigItems/package.nix
new file mode 100644
index 000000000000..bb09df5e8625
--- /dev/null
+++ b/pkgs/by-name/co/copyPkgconfigItems/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "copy-pkg-config-items-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5991df9b36fb..41f307be2373 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -669,10 +669,6 @@ with pkgs;
 
   makeDesktopItem = callPackage ../build-support/make-desktopitem { };
 
-  copyPkgconfigItems = makeSetupHook {
-    name = "copy-pkg-config-items-hook";
-  } ../build-support/setup-hooks/copy-pkgconfig-items.sh;
-
   makePkgconfigItem = callPackage ../build-support/make-pkgconfigitem { };
 
   makeDarwinBundle = callPackage ../build-support/make-darwin-bundle { };
