From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/67] mojave-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:39 +0000
Message-ID: <544598.patch.02bbbca29494@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/02bbbca294946633512853882f858987836426a8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/mo/mojave-gtk-theme/package.nix | 174 -------------------
 pkgs/top-level/aliases.nix                   |   1 +
 2 files changed, 1 insertion(+), 174 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mojave-gtk-theme/package.nix

diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
deleted file mode 100644
index 3b7f5b99aa48..000000000000
--- a/pkgs/by-name/mo/mojave-gtk-theme/package.nix
+++ /dev/null
@@ -1,174 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  glib,
-  gnome-shell,
-  gtk-engine-murrine,
-  gtk_engines,
-  inkscape,
-  jdupes,
-  optipng,
-  sassc,
-  which,
-  buttonSizeVariants ? [ ], # default to standard
-  buttonVariants ? [ ], # default to all
-  colorVariants ? [ ], # default to all
-  opacityVariants ? [ ], # default to all
-  themeVariants ? [ ], # default to MacOS blue
-  wallpapers ? false,
-  gitUpdater,
-}:
-
-let
-
-  pname = "mojave-gtk-theme";
-  version = "2024-11-15";
-
-  main_src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "mojave-gtk-theme";
-    rev = version;
-    hash = "sha256-uL4lO6aWiDfOQkhpTnr/iVx1fI7n/fx7WYr5jDWPfYM=";
-  };
-
-  wallpapers_src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "mojave-gtk-theme";
-    rev = "1dc23c2b45d7e073e080cfb02f43aab0e59b6b2c";
-    hash = "sha256-nkw8gXYx8fN1yn0A5M2fWwOvfUQ6izynxRw5JA61InM=";
-    name = "wallpapers";
-  };
-
-in
-
-lib.checkListOfEnum "${pname}: button size variants" [ "standard" "small" ] buttonSizeVariants
-  lib.checkListOfEnum
-  "${pname}: button variants"
-  [ "standard" "alt" ]
-  buttonVariants
-  lib.checkListOfEnum
-  "${pname}: color variants"
-  [ "light" "dark" ]
-  colorVariants
-  lib.checkListOfEnum
-  "${pname}: opacity variants"
-  [ "standard" "solid" ]
-  opacityVariants
-  lib.checkListOfEnum
-  "${pname}: theme variants"
-  [
-    "default"
-    "blue"
-    "purple"
-    "pink"
-    "red"
-    "orange"
-    "yellow"
-    "green"
-    "grey"
-    "all"
-  ]
-  themeVariants
-
-  stdenvNoCC.mkDerivation
-  {
-    inherit pname version;
-
-    srcs = [ main_src ] ++ lib.optional wallpapers wallpapers_src;
-
-    sourceRoot = main_src.name;
-
-    nativeBuildInputs = [
-      glib
-      gnome-shell
-      inkscape
-      jdupes
-      optipng
-      sassc
-      which
-    ];
-
-    buildInputs = [
-      gtk_engines
-    ];
-
-    propagatedUserEnvPkgs = [
-      gtk-engine-murrine
-    ];
-
-    # These fixup steps are slow and unnecessary.
-    dontPatchELF = true;
-    dontRewriteSymlinks = true;
-
-    postPatch = ''
-      patchShebangs \
-        install.sh \
-        src/main/gtk-3.0/make_gresource_xml.sh \
-        src/main/gtk-4.0/make_gresource_xml.sh
-
-      for f in \
-        render-assets.sh \
-        src/assets/cinnamon/thumbnails/render-thumbnails.sh \
-        src/assets/gtk-2.0/render-assets.sh \
-        src/assets/gtk/common-assets/render-assets.sh \
-        src/assets/gtk/thumbnails/render-thumbnails.sh \
-        src/assets/gtk/windows-assets/render-alt-assets.sh \
-        src/assets/gtk/windows-assets/render-alt-small-assets.sh \
-        src/assets/gtk/windows-assets/render-assets.sh \
-        src/assets/gtk/windows-assets/render-small-assets.sh \
-        src/assets/metacity-1/render-assets.sh \
-        src/assets/xfwm4/render-assets.sh
-      do
-        patchShebangs $f
-        substituteInPlace $f \
-          --replace-fail /usr/bin/inkscape ${inkscape}/bin/inkscape \
-          --replace-fail /usr/bin/optipng ${optipng}/bin/optipng
-      done
-
-      ${lib.optionalString wallpapers ''
-        for f in ../${wallpapers_src.name}/Mojave{,-timed}.xml; do
-          substituteInPlace $f --replace-fail /usr $out
-        done
-      ''}
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      name= ./install.sh \
-        ${lib.optionalString (buttonSizeVariants != [ ]) "--small " + toString buttonSizeVariants} \
-        ${lib.optionalString (buttonVariants != [ ]) "--alt " + toString buttonVariants} \
-        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
-        ${lib.optionalString (opacityVariants != [ ]) "--opacity " + toString opacityVariants} \
-        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
-        --icon nixos \
-        --dest $out/share/themes
-
-      rm $out/share/themes/*/COPYING
-
-      ${lib.optionalString wallpapers ''
-        mkdir -p $out/share/backgrounds/Mojave
-        mkdir -p $out/share/gnome-background-properties
-        cp -a ../${wallpapers_src.name}/Mojave*.jpeg $out/share/backgrounds/Mojave/
-        cp -a ../${wallpapers_src.name}/Mojave-timed.xml $out/share/backgrounds/Mojave/
-        cp -a ../${wallpapers_src.name}/Mojave.xml $out/share/gnome-background-properties/
-      ''}
-
-      # Replace duplicate files with soft links to the first file in each
-      # set of duplicates, reducing the installed size in about 53%
-      jdupes --quiet --link-soft --recurse $out/share
-
-      runHook postInstall
-    '';
-
-    passthru.updateScript = gitUpdater { };
-
-    meta = {
-      description = "Mac OSX Mojave like theme for GTK based desktop environments";
-      homepage = "https://github.com/vinceliuice/Mojave-gtk-theme";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.unix;
-      maintainers = [ lib.maintainers.romildo ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f07e7d91077e..4d7789c7c463 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1613,6 +1613,7 @@ mapAliases {
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   moar = warnAlias "`moar` has been renamed to `moor` by upstream in v2.0.0. See https://github.com/walles/moor/pull/305 for more." pkgs.moor; # Added 2025-09-02
+  mojave-gtk-theme = throw "'mojave-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   mold-wrapped = warnAlias "'mold-wrapped' has been renamed to 'mold'" pkgs.mold; # Added 2025-11-12
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   monitor = pantheon.elementary-monitor; # Added 2025-10-10
