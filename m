From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasper-gtk-theme: reinit at 0-unstable-2025-04-02
Date: Wed, 30 Sep 2026 01:49:43 +0000
Message-ID: <568457.patch.fd28d09ee681@nixpkgs.nixlore.dev>
In-Reply-To: <568457@nixpkgs.nixlore.dev>
References: <568457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568457/commits/fd28d09ee681e4b5ded36c2685487c53f367e941
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ja/jasper-gtk-theme/package.nix  | 106 ++++++++++++++++++
 .../ja/jasper-gtk-theme/remove-gtk2.patch     |  21 ++++
 pkgs/top-level/aliases.nix                    |   1 -
 3 files changed, 127 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ja/jasper-gtk-theme/package.nix
 create mode 100644 pkgs/by-name/ja/jasper-gtk-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/ja/jasper-gtk-theme/package.nix b/pkgs/by-name/ja/jasper-gtk-theme/package.nix
new file mode 100644
index 000000000000..0b12ca7416ca
--- /dev/null
+++ b/pkgs/by-name/ja/jasper-gtk-theme/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  jdupes,
+  nix-update-script,
+  sassc,
+  themeVariants ? [ ], # default: teal
+  colorVariants ? [ ], # default: all
+  sizeVariants ? [ ], # default: standard
+  tweaks ? [ ],
+}:
+
+let
+  pname = "jasper-gtk-theme";
+
+in
+lib.checkListOfEnum "${pname}: theme variants"
+  [
+    "default"
+    "purple"
+    "pink"
+    "red"
+    "orange"
+    "yellow"
+    "green"
+    "blue"
+    "grey"
+    "all"
+  ]
+  themeVariants
+  lib.checkListOfEnum
+  "${pname}: color variants"
+  [ "standard" "light" "dark" ]
+  colorVariants
+  lib.checkListOfEnum
+  "${pname}: size variants"
+  [ "standard" "compact" ]
+  sizeVariants
+  lib.checkListOfEnum
+  "${pname}: tweaks"
+  [
+    "nord"
+    "dracula"
+    "black"
+    "macos"
+  ]
+  tweaks
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2025-04-02";
+
+    src = fetchFromGitHub {
+      owner = "vinceliuice";
+      repo = "Jasper-gtk-theme";
+      rev = "71cb99a6618d839b1058cb8e6660a3b2f63aca70";
+      hash = "sha256-ZWPUyVszDPUdzttAJuIA9caDpP4SQ7mIbCoczxwvsus=";
+    };
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      jdupes
+      sassc
+    ];
+
+    # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
+    # Replace with --no-gtk2 once merged:
+    # https://github.com/vinceliuice/Jasper-gtk-theme/pull/40
+    patches = [ ./remove-gtk2.patch ];
+
+    postPatch = ''
+      patchShebangs .
+    '';
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      name= ./install.sh \
+        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
+        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
+        ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
+        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
+        --dest $out/share/themes
+
+      jdupes --quiet --link-soft --recurse $out/share
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+    meta = {
+      description = "Modern and clean Gtk theme";
+      homepage = "https://github.com/vinceliuice/Jasper-gtk-theme";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.all;
+      maintainers = with lib.maintainers; [ FlorianFranzen ];
+    };
+  }
diff --git a/pkgs/by-name/ja/jasper-gtk-theme/remove-gtk2.patch b/pkgs/by-name/ja/jasper-gtk-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..7898e587abf9
--- /dev/null
+++ b/pkgs/by-name/ja/jasper-gtk-theme/remove-gtk2.patch
@@ -0,0 +1,21 @@
+--- a/install.sh
++++ b/install.sh
+@@ -137,10 +137,6 @@
+   ln -s assets/process-working.svg process-working.svg
+   ln -s assets/no-notifications.svg no-notifications.svg
+ 
+-  mkdir -p                                                                                   "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/main/gtk-2.0/common/"*'.rc'                                              "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets-common${ELSE_DARK:-}"                              "${THEME_DIR}/gtk-2.0/assets"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets${theme}${ELSE_DARK:-}${ctype}/"*"png"              "${THEME_DIR}/gtk-2.0/assets"
+ 
+   mkdir -p                                                                                   "${THEME_DIR}/gtk-3.0"
+   cp -r "${SRC_DIR}/assets/gtk/assets${theme}${ctype}"                                       "${THEME_DIR}/gtk-3.0/assets"
+@@ -600,7 +596,6 @@
+     for color in "${colors[@]}"; do
+       for size in "${sizes[@]}"; do
+         install "${dest:-$DEST_DIR}" "${_name:-$THEME_NAME}" "$theme" "$color" "$size" "$ctype" "$window"
+-        make_gtkrc "${dest:-$DEST_DIR}" "${_name:-$THEME_NAME}" "$theme" "$color" "$size" "$ctype" "$window"
+       done
+     done
+   done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..ecf5d98fdd47 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1243,7 +1243,6 @@ mapAliases {
   jami-client-qt = throw "'jami-client-qt' has been renamed to/replaced by 'jami-client'"; # Converted to throw 2025-10-27
   jami-daemon = throw "'jami-daemon' has been renamed to/replaced by 'jami.daemon'"; # Converted to throw 2025-10-27
   jarowinkler-cpp = throw "'jarowinkler-cpp' has been removed because it was deprecated and archived upstream. Consider using 'rapidfuzz-cpp' instead"; # Added 2026-01-15
-  jasper-gtk-theme = throw "'jasper-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   javaCup = warnAlias "'javaCup' has been renamed to 'java-cup'" java-cup; # Added 2026-02-08
   jdk23 = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
   jdk23_headless = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
