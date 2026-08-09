From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] kde: add darwin-bundle-hook to simplify bundle clean up
Date: Sun, 09 Aug 2026 16:05:05 +0000
Message-ID: <550837.patch.ca2e44a779c4@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/ca2e44a779c4d971f80cdd4a69a036859c01876d
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extra-cmake-modules/ecm-hook.sh           |  2 +-
 pkgs/kde/lib/darwin-bundle-hook.sh            | 43 +++++++++++++++++++
 pkgs/kde/lib/iconutil-compat.py               | 25 +++++++++++
 pkgs/kde/lib/mk-kde-derivation.nix            | 14 ++++++
 4 files changed, 83 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/lib/darwin-bundle-hook.sh
 create mode 100644 pkgs/kde/lib/iconutil-compat.py

diff --git a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
index 2bd98567724d..9c27c562078b 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
+++ b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
@@ -15,7 +15,7 @@ ecmPostHook() {
     # Because we need to use absolute paths here, we must set *all* the paths.
     # Keep this in sync with https://github.com/KDE/extra-cmake-modules/blob/master/kde-modules/KDEInstallDirs6.cmake
     if [ "$(uname)" = "Darwin" ]; then
-        appendToVar cmakeFlags "-DKDE_INSTALL_BUNDLEDIR=${!outputBin}/Applications/KDE"
+        appendToVar cmakeFlags "-DKDE_INSTALL_BUNDLEDIR=${!outputBin}/Applications"
     fi
 
     appendToVar cmakeFlags "-DKDE_INSTALL_EXECROOTDIR=${!outputBin}"
diff --git a/pkgs/kde/lib/darwin-bundle-hook.sh b/pkgs/kde/lib/darwin-bundle-hook.sh
new file mode 100644
index 000000000000..24554067bf58
--- /dev/null
+++ b/pkgs/kde/lib/darwin-bundle-hook.sh
@@ -0,0 +1,43 @@
+# shellcheck shell=bash
+# shellcheck disable=SC2154
+
+fixDarwinBundles() {
+    # Just in case it doesn't work with all of them
+    if [ -n "${dontFixupDarwinBundle-}" ]; then
+        return
+    fi
+
+    local prefix="${!outputBin}"
+    local app name f
+
+    for app in "$prefix"/bin/*.app; do
+        [ -e "$app" ] || continue
+        mkdir -p "$prefix/Applications"
+        mv "$app" "$prefix/Applications/"
+    done
+
+    for app in "$prefix"/Applications/*.app; do
+        [ -e "$app" ] || continue
+        name="$(basename "$app" .app)"
+
+        mkdir -p "$app/Contents/Resources"
+        for f in "$prefix"/share/*; do
+            if [ ! -e "$app/Contents/Resources/$(basename "$f")" ]; then
+                ln -s "$f" "$app/Contents/Resources/"
+            fi
+        done
+
+        for f in "$prefix"/bin/*; do
+            if [ -f "$f" ] && [ -x "$f" ] && [ ! -e "$app/Contents/MacOS/$(basename "$f")" ]; then
+                ln -s "$f" "$app/Contents/MacOS/"
+            fi
+        done
+
+        if [ -e "$app/Contents/MacOS/$name" ] && [ ! -e "$prefix/bin/$name" ]; then
+            mkdir -p "$prefix/bin"
+            ln -s "$app/Contents/MacOS/$name" "$prefix/bin/$name"
+        fi
+    done
+}
+
+postInstallHooks+=('fixDarwinBundles')
diff --git a/pkgs/kde/lib/iconutil-compat.py b/pkgs/kde/lib/iconutil-compat.py
new file mode 100644
index 000000000000..2e6895a83344
--- /dev/null
+++ b/pkgs/kde/lib/iconutil-compat.py
@@ -0,0 +1,25 @@
+import argparse
+import os
+import shutil
+import sys
+from pathlib import Path
+
+# https://manp.gs/mac/1/iconutil
+parser = argparse.ArgumentParser(
+    description="iconutil compatibility shim"
+)
+parser.add_argument("-c", "--convert", required=True, choices=["icns"])
+parser.add_argument("-o", "--output", type=Path)
+parser.add_argument("iconset", type=Path)
+args = parser.parse_args()
+
+output = args.output or args.iconset.with_suffix(".icns")
+icons = sorted(str(f) for f in args.iconset.glob("icon_*.png"))
+if not icons:
+    sys.exit(f"no usable icons in {args.iconset}")
+
+icnsutil = shutil.which("icnsutil")
+if icnsutil is None:
+    sys.exit("icnsutil not found in PATH")
+
+os.execv(icnsutil, [icnsutil, "compose", "--toc", "-f", str(output), *icons])
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index bc4b3124b4e4..b1867cc61978 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -9,6 +9,7 @@ self:
   python3,
   python3Packages,
   jq,
+  writers,
 }:
 let
   dependencies = (lib.importJSON ../generated/dependencies.json).dependencies;
@@ -50,6 +51,14 @@ let
     meta.license = lib.licenses.mit;
   } ./move-outputs-hook.sh;
 
+  darwinBundleHook = makeSetupHook {
+    name = "kf6-darwin-bundle-hook";
+    meta.license = lib.licenses.mit;
+  } ./darwin-bundle-hook.sh;
+
+  # Compatibility layer for getting past iconutil not being in the nix sandbox.
+  iconutilCompat = writers.writePython3Bin "iconutil" { } ./iconutil-compat.py;
+
   qmllintHook = makeSetupHook {
     name = "qmllint-validate-hook";
     substitutions = {
@@ -118,6 +127,11 @@ let
       moveOutputsHook
       qmllintHook
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwinBundleHook
+      iconutilCompat
+      python3Packages.icnsutil
+    ]
     ++ lib.optionals hasPythonBindings [
       python3Packages.shiboken6
       python3Packages.shiboken6-generator
