From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installFonts: move to pkgs/by-name
Date: Mon, 15 Jun 2026 21:41:41 +0000
Message-ID: <532094.patch.392f1151c77c@nixpkgs.nixlore.dev>
In-Reply-To: <532094@nixpkgs.nixlore.dev>
References: <532094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532094/commits/392f1151c77c9e1e29a16a474efa96ff43c0f083
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will prevent unnecessary pings, as seen in
https://github.com/NixOS/nixpkgs/issues/532030#issuecomment-4711382871
---
 .../setup-hooks/install-fonts.sh              | 61 -------------------
 pkgs/by-name/in/installFonts/install-fonts.sh | 61 +++++++++++++++++++
 pkgs/by-name/in/installFonts/package.nix      | 17 ++++++
 pkgs/top-level/all-packages.nix               | 13 ----
 4 files changed, 78 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/install-fonts.sh
 create mode 100644 pkgs/by-name/in/installFonts/install-fonts.sh
 create mode 100644 pkgs/by-name/in/installFonts/package.nix

diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
deleted file mode 100644
index 46909fe83c03..000000000000
--- a/pkgs/build-support/setup-hooks/install-fonts.sh
+++ /dev/null
@@ -1,61 +0,0 @@
-# shellcheck shell=bash
-
-# Setup hook that installs font files to their respective locations.
-#
-# Example usage in a derivation:
-#
-#   { …, installFonts, … }:
-#
-#   stdenvNoCC.mkDerivation {
-#     …
-#     outputs = [
-#       "out"
-#       "webfont" # If .woff or .woff2 output is desired
-#     ];
-#
-#     nativeBuildInputs = [ installFonts ];
-#     …
-#   }
-#
-# This hook also provides an `installFont` function that can be used to install
-# additional fonts of a particular extension into their respective folder.
-#
-preInstallHooks+=(installFonts)
-
-installFont() {
-  if (($# != 2)); then
-    nixErrorLog "expected 2 arguments!"
-    nixErrorLog "usage: installFont fontExt outDir"
-    exit 1
-  fi
-
-  find -iname "*.$1" -print0 | xargs -0 -r install -m644 -D -t "$2"
-}
-
-installFonts() {
-  if [ "${dontInstallFonts-}" == 1 ]; then return; fi
-
-  installFont 'ttf' "$out/share/fonts/truetype"
-  installFont 'ttc' "$out/share/fonts/truetype"
-  installFont 'otf' "$out/share/fonts/opentype"
-  installFont 'otc' "$out/share/fonts/opentype"
-  installFont 'pfa' "$out/share/fonts/type1"
-  installFont 'pfb' "$out/share/fonts/type1"
-  installFont 'pfm' "$out/share/fonts/type1"
-  installFont 'afm' "$out/share/fonts/type1"
-  installFont 'bdf' "$out/share/fonts/misc"
-  installFont 'pcf' "$out/share/fonts/misc"
-  installFont 'otb' "$out/share/fonts/misc"
-  installFont 'pcf.gz' "$out/share/fonts/misc"
-  installFont 'psf' "$out/share/consolefonts"
-  installFont 'psfu' "$out/share/consolefonts"
-
-  if [ -n "${webfont-}" ]; then
-    installFont 'woff' "$webfont/share/fonts/woff"
-    installFont 'woff2' "$webfont/share/fonts/woff2"
-  elif [[ "${dontInstallWebfonts-}" != 1 && -n "$(find . \( -iname "*.woff" -o -iname "*.woff2" \) -print)" ]]; then
-    nixErrorLog "Consider adding \"webfont\" to outputs to install woff/woff2 files."
-    nixErrorLog "Alternatively, set dontInstallWebfonts to silence this."
-    exit 1
-  fi
-}
diff --git a/pkgs/by-name/in/installFonts/install-fonts.sh b/pkgs/by-name/in/installFonts/install-fonts.sh
new file mode 100644
index 000000000000..46909fe83c03
--- /dev/null
+++ b/pkgs/by-name/in/installFonts/install-fonts.sh
@@ -0,0 +1,61 @@
+# shellcheck shell=bash
+
+# Setup hook that installs font files to their respective locations.
+#
+# Example usage in a derivation:
+#
+#   { …, installFonts, … }:
+#
+#   stdenvNoCC.mkDerivation {
+#     …
+#     outputs = [
+#       "out"
+#       "webfont" # If .woff or .woff2 output is desired
+#     ];
+#
+#     nativeBuildInputs = [ installFonts ];
+#     …
+#   }
+#
+# This hook also provides an `installFont` function that can be used to install
+# additional fonts of a particular extension into their respective folder.
+#
+preInstallHooks+=(installFonts)
+
+installFont() {
+  if (($# != 2)); then
+    nixErrorLog "expected 2 arguments!"
+    nixErrorLog "usage: installFont fontExt outDir"
+    exit 1
+  fi
+
+  find -iname "*.$1" -print0 | xargs -0 -r install -m644 -D -t "$2"
+}
+
+installFonts() {
+  if [ "${dontInstallFonts-}" == 1 ]; then return; fi
+
+  installFont 'ttf' "$out/share/fonts/truetype"
+  installFont 'ttc' "$out/share/fonts/truetype"
+  installFont 'otf' "$out/share/fonts/opentype"
+  installFont 'otc' "$out/share/fonts/opentype"
+  installFont 'pfa' "$out/share/fonts/type1"
+  installFont 'pfb' "$out/share/fonts/type1"
+  installFont 'pfm' "$out/share/fonts/type1"
+  installFont 'afm' "$out/share/fonts/type1"
+  installFont 'bdf' "$out/share/fonts/misc"
+  installFont 'pcf' "$out/share/fonts/misc"
+  installFont 'otb' "$out/share/fonts/misc"
+  installFont 'pcf.gz' "$out/share/fonts/misc"
+  installFont 'psf' "$out/share/consolefonts"
+  installFont 'psfu' "$out/share/consolefonts"
+
+  if [ -n "${webfont-}" ]; then
+    installFont 'woff' "$webfont/share/fonts/woff"
+    installFont 'woff2' "$webfont/share/fonts/woff2"
+  elif [[ "${dontInstallWebfonts-}" != 1 && -n "$(find . \( -iname "*.woff" -o -iname "*.woff2" \) -print)" ]]; then
+    nixErrorLog "Consider adding \"webfont\" to outputs to install woff/woff2 files."
+    nixErrorLog "Alternatively, set dontInstallWebfonts to silence this."
+    exit 1
+  fi
+}
diff --git a/pkgs/by-name/in/installFonts/package.nix b/pkgs/by-name/in/installFonts/package.nix
new file mode 100644
index 000000000000..05ea61967f35
--- /dev/null
+++ b/pkgs/by-name/in/installFonts/package.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "install-fonts-hook";
+  meta = {
+    description = "Copies standard font extension into their respective installation path";
+    maintainers = with lib.maintainers; [
+      pancaek
+      sigmanificient
+      jopejoe1
+    ];
+    license = lib.licenses.mit;
+  };
+} ./install-fonts.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc448d0e2a6e..e40765dd7e93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -753,19 +753,6 @@ with pkgs;
 
   makeDesktopItem = callPackage ../build-support/make-desktopitem { };
 
-  installFonts = makeSetupHook {
-    name = "install-fonts-hook";
-    meta = {
-      description = "Copies standard font extension into their respective installation path";
-      maintainers = with lib.maintainers; [
-        pancaek
-        sigmanificient
-        jopejoe1
-      ];
-      license = lib.licenses.mit;
-    };
-  } ../build-support/setup-hooks/install-fonts.sh;
-
   copyPkgconfigItems = makeSetupHook {
     name = "copy-pkg-config-items-hook";
     meta.license = lib.licenses.mit;
