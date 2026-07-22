From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/67] vimix-gtk-themes: remove
Date: Wed, 22 Jul 2026 15:58:04 +0000
Message-ID: <544598.patch.bcdf2b8cacfc@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/bcdf2b8cacfcbaf7334e1d14d70ba36375e5fc63
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/vi/vimix-gtk-themes/package.nix | 94 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 94 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vimix-gtk-themes/package.nix

diff --git a/pkgs/by-name/vi/vimix-gtk-themes/package.nix b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
deleted file mode 100644
index a26020a691cd..000000000000
--- a/pkgs/by-name/vi/vimix-gtk-themes/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gnome-shell,
-  gtk-engine-murrine,
-  gtk_engines,
-  jdupes,
-  sassc,
-  gitUpdater,
-  themeVariants ? [ ], # default: doder (blue)
-  colorVariants ? [ ], # default: all
-  sizeVariants ? [ ], # default: standard
-  tweaks ? [ ],
-}:
-
-lib.checkListOfEnum "vimix-gtk-themes: theme variants"
-  [
-    "doder"
-    "beryl"
-    "ruby"
-    "amethyst"
-    "jade"
-    "grey"
-    "all"
-  ]
-  themeVariants
-  lib.checkListOfEnum
-  "vimix-gtk-themes: color variants"
-  [ "standard" "light" "dark" ]
-  colorVariants
-  lib.checkListOfEnum
-  "vimix-gtk-themes: size variants"
-  [ "standard" "compact" "all" ]
-  sizeVariants
-  lib.checkListOfEnum
-  "vimix-gtk-themes: tweaks"
-  [ "flat" "grey" "mix" "translucent" ]
-  tweaks
-
-  stdenvNoCC.mkDerivation
-  rec {
-    pname = "vimix-gtk-themes";
-    version = "2025-06-20";
-
-    src = fetchFromGitHub {
-      owner = "vinceliuice";
-      repo = "vimix-gtk-themes";
-      rev = version;
-      sha256 = "uRm6v+Zag4FO7nFVcHhZjVhOfdOeYBZYQym0IBR8+HU=";
-    };
-
-    nativeBuildInputs = [
-      gnome-shell # needed to determine the gnome-shell version
-      jdupes
-      sassc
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
-    postPatch = ''
-      patchShebangs install.sh
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share/themes
-      name= HOME="$TMPDIR" ./install.sh \
-        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
-        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
-        ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
-        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
-        --dest $out/share/themes
-      rm $out/share/themes/*/{AUTHORS,LICENSE}
-      jdupes --quiet --link-soft --recurse $out/share
-      runHook postInstall
-    '';
-
-    passthru.updateScript = gitUpdater { };
-
-    meta = {
-      description = "Flat Material Design theme for GTK based desktop environments";
-      homepage = "https://github.com/vinceliuice/vimix-gtk-themes";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.unix;
-      maintainers = [ lib.maintainers.romildo ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5c9bfc813f74..61e5b029f048 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2457,6 +2457,7 @@ mapAliases {
   vim_configurable = throw "'vim_configurable' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
   vimacs = throw "'vimacs' has been removed due to lack of maintenance"; # Added 2026-07-07
   vimHugeX = throw "'vimHugeX' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
+  vimix-gtk-themes = throw "'vimix-gtk-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   vimpc = throw "'vimpc' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
   virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   virtkey = throw "'virtkey' has been removed, as it was unmaintained, abandoned upstream, and relied on gtk2."; # Added 2025-10-12
