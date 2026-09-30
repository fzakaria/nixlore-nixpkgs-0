From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojave-gtk-theme: reinit at 2024-11-15
Date: Wed, 30 Sep 2026 01:49:40 +0000
Message-ID: <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
In-Reply-To: <568456@nixpkgs.nixlore.dev>
References: <568456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568456/commits/3729990b4b3b90f6c6b400c036b6022405738922
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mo/mojave-gtk-theme/package.nix  | 154 ++++++++++++++++++
 .../mo/mojave-gtk-theme/remove-gtk2.patch     |  18 ++
 pkgs/top-level/aliases.nix                    |   1 -
 3 files changed, 172 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/mo/mojave-gtk-theme/package.nix
 create mode 100644 pkgs/by-name/mo/mojave-gtk-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
new file mode 100644
index 000000000000..5ad9ed954d09
--- /dev/null
+++ b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  glib,
+  gnome-shell,
+  inkscape,
+  jdupes,
+  optipng,
+  sassc,
+  which,
+  buttonSizeVariants ? [ ], # default to standard
+  buttonVariants ? [ ], # default to all
+  colorVariants ? [ ], # default to all
+  opacityVariants ? [ ], # default to all
+  themeVariants ? [ ], # default to MacOS blue
+  wallpapers ? false,
+  nix-update-script,
+}:
+
+let
+
+  pname = "mojave-gtk-theme";
+  version = "2024-11-15";
+
+  main_src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "mojave-gtk-theme";
+    tag = version;
+    hash = "sha256-uL4lO6aWiDfOQkhpTnr/iVx1fI7n/fx7WYr5jDWPfYM=";
+  };
+
+  wallpapers_src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "mojave-gtk-theme";
+    rev = "1dc23c2b45d7e073e080cfb02f43aab0e59b6b2c";
+    hash = "sha256-nkw8gXYx8fN1yn0A5M2fWwOvfUQ6izynxRw5JA61InM=";
+    name = "wallpapers";
+  };
+
+in
+
+lib.checkListOfEnum "${pname}: button size variants" [ "standard" "small" ] buttonSizeVariants
+  lib.checkListOfEnum
+  "${pname}: button variants"
+  [ "standard" "alt" ]
+  buttonVariants
+  lib.checkListOfEnum
+  "${pname}: color variants"
+  [ "light" "dark" ]
+  colorVariants
+  lib.checkListOfEnum
+  "${pname}: opacity variants"
+  [ "standard" "solid" ]
+  opacityVariants
+  lib.checkListOfEnum
+  "${pname}: theme variants"
+  [
+    "default"
+    "blue"
+    "purple"
+    "pink"
+    "red"
+    "orange"
+    "yellow"
+    "green"
+    "grey"
+    "all"
+  ]
+  themeVariants
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname version;
+
+    srcs = [ main_src ] ++ lib.optional wallpapers wallpapers_src;
+
+    sourceRoot = main_src.name;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      glib
+      gnome-shell
+      inkscape
+      jdupes
+      optipng
+      sassc
+      which
+    ];
+
+    # These fixup steps are slow and unnecessary.
+    dontPatchELF = true;
+    dontRewriteSymlinks = true;
+
+    # The GTK2 themes need gtk-engine-murrine and gtk_engines, which are no
+    # longer packaged.
+    # Replace with --no-gtk2 once merged:
+    # https://github.com/vinceliuice/Mojave-gtk-theme/pull/270
+    patches = [ ./remove-gtk2.patch ];
+
+    postPatch = ''
+      patchShebangs .
+    ''
+    + lib.optionalString wallpapers ''
+      for f in ../${wallpapers_src.name}/Mojave{,-timed}.xml; do
+        substituteInPlace $f --replace-fail /usr $out
+      done
+    '';
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      name= ./install.sh \
+        ${lib.optionalString (buttonSizeVariants != [ ]) "--small " + toString buttonSizeVariants} \
+        ${lib.optionalString (buttonVariants != [ ]) "--alt " + toString buttonVariants} \
+        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
+        ${lib.optionalString (opacityVariants != [ ]) "--opacity " + toString opacityVariants} \
+        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
+        --icon nixos \
+        --dest $out/share/themes
+
+      rm $out/share/themes/*/COPYING
+
+
+      ${lib.optionalString wallpapers ''
+        mkdir -p $out/share/backgrounds/Mojave
+        mkdir -p $out/share/gnome-background-properties
+        cp -a ../${wallpapers_src.name}/Mojave*.jpeg $out/share/backgrounds/Mojave/
+        cp -a ../${wallpapers_src.name}/Mojave-timed.xml $out/share/backgrounds/Mojave/
+        cp -a ../${wallpapers_src.name}/Mojave.xml $out/share/gnome-background-properties/
+      ''}
+
+      # Replace duplicate files with soft links to the first file in each
+      # set of duplicates, reducing the installed size in about 53%
+      jdupes --quiet --link-soft --recurse $out/share
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Mac OSX Mojave like theme for GTK based desktop environments";
+      homepage = "https://github.com/vinceliuice/Mojave-gtk-theme";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.all;
+      maintainers = with lib.maintainers; [ FlorianFranzen ];
+    };
+  }
diff --git a/pkgs/by-name/mo/mojave-gtk-theme/remove-gtk2.patch b/pkgs/by-name/mo/mojave-gtk-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..f3c0b680e7da
--- /dev/null
+++ b/pkgs/by-name/mo/mojave-gtk-theme/remove-gtk2.patch
@@ -0,0 +1,18 @@
+--- a/install.sh
++++ b/install.sh
+@@ -139,15 +139,6 @@
+   mv -f assets/process-working.svg process-working.svg
+   mv -f assets/no-notifications.svg no-notifications.svg
+ 
+-  mkdir -p                                                                                   "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/main/gtk-2.0/gtkrc${color}${theme}"                                      "${THEME_DIR}/gtk-2.0/gtkrc"
+-  cp -r "${SRC_DIR}/main/gtk-2.0/menubar-toolbar${color}.rc"                                 "${THEME_DIR}/gtk-2.0/menubar-toolbar.rc"
+-  cp -r "${SRC_DIR}/main/gtk-2.0/common/"*'.rc'                                              "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets${color}"                                           "${THEME_DIR}/gtk-2.0/assets"
+-
+-  if [[ ${theme} != '-default' ]]; then
+-    cp -r "${SRC_DIR}/assets/gtk-2.0/assets${color}${theme}/"*'.png'                         "${THEME_DIR}/gtk-2.0/assets"
+-  fi
+ 
+   mkdir -p                                                                                   "${THEME_DIR}/gtk-3.0"
+   cp -r "${SRC_DIR}/assets/gtk/common-assets/assets"                                         "${THEME_DIR}/gtk-3.0"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06f81ac58066..ed9ccf199b36 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1780,7 +1780,6 @@ mapAliases {
   mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   moar = warnAlias "`moar` has been renamed to `moor` by upstream in v2.0.0. See https://github.com/walles/moor/pull/305 for more." pkgs.moor; # Added 2025-09-02
   modest = throw "'modest' has been removed due to being unmaintained upstream"; # Added 2026-10-03
-  mojave-gtk-theme = throw "'mojave-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   mold-wrapped = warnAlias "'mold-wrapped' has been renamed to 'mold'" pkgs.mold; # Added 2025-11-12
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   monitor = pantheon.elementary-monitor; # Added 2025-10-10
