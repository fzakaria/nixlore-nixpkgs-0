From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruvbox-gtk-theme: re-init at 0-unstable-2025-10-23
Date: Mon, 03 Aug 2026 22:18:04 +0000
Message-ID: <548953.patch.f47a0d15e19f@nixpkgs.nixlore.dev>
In-Reply-To: <548953@nixpkgs.nixlore.dev>
References: <548953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548953/commits/f47a0d15e19f1a657cf26a19833b5d20013cb8dc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do-not-install-gtk-2.0.diff               |  18 +++
 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix | 127 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 -
 3 files changed, 145 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gr/gruvbox-gtk-theme/do-not-install-gtk-2.0.diff
 create mode 100644 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix

diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/do-not-install-gtk-2.0.diff b/pkgs/by-name/gr/gruvbox-gtk-theme/do-not-install-gtk-2.0.diff
new file mode 100644
index 000000000000..f8cc4de551bd
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-gtk-theme/do-not-install-gtk-2.0.diff
@@ -0,0 +1,18 @@
+diff --git a/themes/install.sh b/themes/install.sh
+index 71622787..e6fd4f99 100755
+--- a/themes/install.sh
++++ b/themes/install.sh
+@@ -131,13 +131,6 @@ install() {
+     ln -s assets/process-working.svg process-working.svg
+     ln -s assets/no-notifications.svg no-notifications.svg
+ 
+-    # GTK2 Themes
+-    mkdir -p "${THEME_DIR}/gtk-2.0"
+-    # cp -r "${SRC_DIR}/main/gtk-2.0/gtkrc${theme}${ELSE_DARK:-}${ctype}" 				 "${THEME_DIR}/gtk-2.0/gtkrc"
+-    cp -r "${SRC_DIR}/main/gtk-2.0/common/"*'.rc' "${THEME_DIR}/gtk-2.0"
+-    cp -r "${SRC_DIR}/assets/gtk-2.0/assets-common${ELSE_DARK:-}" "${THEME_DIR}/gtk-2.0/assets"
+-    cp -r "${SRC_DIR}/assets/gtk-2.0/assets${theme}${ELSE_DARK:-}${ctype}/"*"png" "${THEME_DIR}/gtk-2.0/assets"
+-
+     # GTK3 Themes
+     mkdir -p "${THEME_DIR}/gtk-3.0"
+     cp -r "${SRC_DIR}/assets/gtk/assets${theme}${ctype}" "${THEME_DIR}/gtk-3.0/assets"
diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
new file mode 100644
index 000000000000..21d09c9ecf6c
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  sassc,
+  gnome-shell,
+  unstableGitUpdater,
+  writeShellScriptBin,
+  colorVariants ? [ ],
+  sizeVariants ? [ ],
+  themeVariants ? [ ],
+  tweakVariants ? [ ],
+  iconVariants ? [ ],
+}:
+
+let
+  pname = "gruvbox-gtk-theme";
+  colorVariantList = [
+    "dark"
+    "light"
+  ];
+  sizeVariantList = [
+    "compact"
+    "standard"
+  ];
+  themeVariantList = [
+    "default"
+    "green"
+    "grey"
+    "orange"
+    "pink"
+    "purple"
+    "red"
+    "teal"
+    "yellow"
+    "all"
+  ];
+  tweakVariantList = [
+    "medium"
+    "soft"
+    "black"
+    "float"
+    "outline"
+    "macos"
+  ];
+  iconVariantList = [
+    "Dark"
+    "Light"
+  ];
+in
+lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib.checkListOfEnum
+  "${pname}: sizeVariants"
+  sizeVariantList
+  sizeVariants
+  lib.checkListOfEnum
+  "${pname}: themeVariants"
+  themeVariantList
+  themeVariants
+  lib.checkListOfEnum
+  "${pname}: tweakVariants"
+  tweakVariantList
+  tweakVariants
+  lib.checkListOfEnum
+  "${pname}: iconVariants"
+  iconVariantList
+  iconVariants
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2025-10-23";
+
+    src = fetchFromGitHub {
+      owner = "Fausto-Korpsvart";
+      repo = "Gruvbox-GTK-Theme";
+      rev = "578cd220b5ff6e86b078a6111d26bb20ec8c733f";
+      hash = "sha256-RXoPj/aj9OCTIi8xWatG0QpDAUh102nFOipdSIiqt7o=";
+    };
+
+    patches = [
+      ./do-not-install-gtk-2.0.diff
+    ];
+
+    nativeBuildInputs = [
+      # only used for version sensing
+      (writeShellScriptBin "gnome-shell" ''
+        echo "${gnome-shell.version}"
+      '')
+      sassc
+    ];
+
+    dontBuild = true;
+
+    passthru.updateScript = unstableGitUpdater { };
+
+    postPatch = ''
+      patchShebangs themes/install.sh
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/share/themes
+      cd themes
+      ./install.sh -n Gruvbox \
+      ${lib.optionalString (colorVariants != [ ]) "-c " + toString colorVariants} \
+      ${lib.optionalString (sizeVariants != [ ]) "-s " + toString sizeVariants} \
+      ${lib.optionalString (themeVariants != [ ]) "-t " + toString themeVariants} \
+      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
+      -d "$out/share/themes"
+      cd ../icons
+      ${lib.optionalString (iconVariants != [ ]) ''
+        mkdir -p $out/share/icons
+        cp -a ${toString (map (v: "Gruvbox-${v}") iconVariants)} $out/share/icons/
+      ''}
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "GTK theme based on the Gruvbox colour palette";
+      homepage = "https://github.com/Fausto-Korpsvart/Gruvbox-GTK-Theme";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [
+        luftmensch-luftmensch
+      ];
+    };
+  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c389502b95d..bf771e096bf6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1038,7 +1038,6 @@ mapAliases {
   grip = throw "'grip' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-30
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-  gruvbox-gtk-theme = throw "'gruvbox-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gruvbox-material-gtk-theme = throw "'gruvbox-material-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
