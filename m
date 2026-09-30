From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite-gtk-theme: reinit at 2026-08-23
Date: Wed, 30 Sep 2026 01:49:38 +0000
Message-ID: <568455.patch.87838abea369@nixpkgs.nixlore.dev>
In-Reply-To: <568455@nixpkgs.nixlore.dev>
References: <568455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568455/commits/87838abea3699593fdc17c287a725db2468c99f0
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../by-name/gr/graphite-gtk-theme/package.nix | 138 ++++++++++++++++++
 .../gr/graphite-gtk-theme/remove-gtk2.patch   |  15 ++
 pkgs/top-level/aliases.nix                    |   1 -
 3 files changed, 153 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gr/graphite-gtk-theme/package.nix
 create mode 100644 pkgs/by-name/gr/graphite-gtk-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
new file mode 100644
index 000000000000..6288f1bf637a
--- /dev/null
+++ b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  jdupes,
+  sassc,
+  themeVariants ? [ ], # default: blue
+  colorVariants ? [ ], # default: all
+  sizeVariants ? [ ], # default: standard
+  tweaks ? [ ],
+  wallpapers ? false,
+  withGrub ? false,
+  grubScreens ? [ ], # default: 1080p
+}:
+
+let
+  pname = "graphite-gtk-theme";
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
+    "teal"
+    "blue"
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
+    "black"
+    "darker"
+    "rimless"
+    "normal"
+    "float"
+    "colorful"
+  ]
+  tweaks
+  lib.checkListOfEnum
+  "${pname}: grub screens"
+  [ "1080p" "2k" "4k" ]
+  grubScreens
+
+  stdenvNoCC.mkDerivation
+  (finalAttrs: {
+    inherit pname;
+    version = "2026-08-23";
+
+    src = fetchFromGitHub {
+      owner = "vinceliuice";
+      repo = "graphite-gtk-theme";
+      tag = finalAttrs.version;
+      hash = "sha256-hovFi3UQb/DFVtQv43TjSoTF2IMNrkjtozj29dPJY64=";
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
+    # https://github.com/vinceliuice/Graphite-gtk-theme/pull/228
+    patches = [ ./remove-gtk2.patch ];
+
+    postPatch = ''
+      patchShebangs .
+
+      # install_app puts a GTK4 theme-switcher GUI in $HOME; this package ships themes.
+      substituteInPlace install.sh \
+        --replace-fail "install_theme && install_app" "install_theme"
+
+      substituteInPlace wallpaper/install-wallpapers.sh \
+       --replace-fail /usr/share $out/share \
+       --replace-fail '[[ "$UID" -eq "$ROOT_UID" ]]' true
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
+      ${lib.optionalString wallpapers "sh -x wallpaper/install-wallpapers.sh"}
+
+      ${lib.optionalString withGrub ''
+        (
+        cd other/grub2
+
+        patchShebangs install.sh
+
+        ./install.sh --justcopy --dest $out/share/grub/themes \
+          ${lib.optionalString (builtins.elem "nord" tweaks) "--theme nord"} \
+          ${lib.optionalString (grubScreens != [ ]) "--screen " + toString grubScreens}
+        )
+      ''}
+
+      jdupes --quiet --link-soft --recurse $out/share
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Flat Gtk+ theme based on Elegant Design";
+      homepage = "https://github.com/vinceliuice/Graphite-gtk-theme";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.all;
+      maintainers = with lib.maintainers; [ FlorianFranzen ];
+    };
+  })
diff --git a/pkgs/by-name/gr/graphite-gtk-theme/remove-gtk2.patch b/pkgs/by-name/gr/graphite-gtk-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..cb9c467184d7
--- /dev/null
+++ b/pkgs/by-name/gr/graphite-gtk-theme/remove-gtk2.patch
@@ -0,0 +1,15 @@
+--- a/install.sh
++++ b/install.sh
+@@ -176,12 +176,6 @@
+   ln -s assets/process-working.svg process-working.svg
+   ln -s assets/no-notifications.svg no-notifications.svg
+ 
+-  mkdir -p                                                                                   "${THEME_DIR}/gtk-2.0"
+-  # cp -r "${SRC_DIR}/main/gtk-2.0/gtkrc${theme}${ELSE_DARK:-}${ctype}"                        "${THEME_DIR}/gtk-2.0/gtkrc"
+-  make_gtkrc
+-  cp -r "${SRC_DIR}/main/gtk-2.0/common/"*'.rc'                                              "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets-common${ELSE_DARK:-}${ctype}"                      "${THEME_DIR}/gtk-2.0/assets"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets${theme}${ELSE_DARK:-}${ctype}/"*.png               "${THEME_DIR}/gtk-2.0/assets"
+ 
+   mkdir -p                                                                                   "${THEME_DIR}/gtk-3.0"
+   local gtk_assets="assets${theme}"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..fe16108e0523 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1118,7 +1118,6 @@ mapAliases {
   gradleGen = throw "'gradleGen' has been moved to `gradle-packages.mkGradle`."; # Added 2025-11-02
   grafana_reporter = throw "'grafana_reporter' has been renamed to/replaced by 'grafana-reporter'"; # Converted to throw 2025-10-27
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
-  graphite-gtk-theme = throw "'graphite-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   grepm = throw "'grepm' has been removed as it was unmaintained"; # Added 2026-09-20
   grig = throw "'grig' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-14
