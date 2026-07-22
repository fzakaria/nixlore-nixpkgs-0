From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/67] gruvbox-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:19 +0000
Message-ID: <544598.patch.20282c9248ee@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/20282c9248eeb8671b6163c2cb2573b28b60619d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix | 120 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 120 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix

diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
deleted file mode 100644
index 56cb557554af..000000000000
--- a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  sassc,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  unstableGitUpdater,
-  colorVariants ? [ ],
-  sizeVariants ? [ ],
-  themeVariants ? [ ],
-  tweakVariants ? [ ],
-  iconVariants ? [ ],
-}:
-
-let
-  pname = "gruvbox-gtk-theme";
-  colorVariantList = [
-    "dark"
-    "light"
-  ];
-  sizeVariantList = [
-    "compact"
-    "standard"
-  ];
-  themeVariantList = [
-    "default"
-    "green"
-    "grey"
-    "orange"
-    "pink"
-    "purple"
-    "red"
-    "teal"
-    "yellow"
-    "all"
-  ];
-  tweakVariantList = [
-    "medium"
-    "soft"
-    "black"
-    "float"
-    "outline"
-    "macos"
-  ];
-  iconVariantList = [
-    "Dark"
-    "Light"
-  ];
-in
-lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib.checkListOfEnum
-  "${pname}: sizeVariants"
-  sizeVariantList
-  sizeVariants
-  lib.checkListOfEnum
-  "${pname}: themeVariants"
-  themeVariantList
-  themeVariants
-  lib.checkListOfEnum
-  "${pname}: tweakVariants"
-  tweakVariantList
-  tweakVariants
-  lib.checkListOfEnum
-  "${pname}: iconVariants"
-  iconVariantList
-  iconVariants
-
-  stdenvNoCC.mkDerivation
-  {
-    inherit pname;
-    version = "0-unstable-2025-10-23";
-
-    src = fetchFromGitHub {
-      owner = "Fausto-Korpsvart";
-      repo = "Gruvbox-GTK-Theme";
-      rev = "578cd220b5ff6e86b078a6111d26bb20ec8c733f";
-      hash = "sha256-RXoPj/aj9OCTIi8xWatG0QpDAUh102nFOipdSIiqt7o=";
-    };
-
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-    nativeBuildInputs = [ sassc ];
-    buildInputs = [ gnome-themes-extra ];
-
-    dontBuild = true;
-
-    passthru.updateScript = unstableGitUpdater { };
-
-    postPatch = ''
-      patchShebangs themes/install.sh
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share/themes
-      cd themes
-      ./install.sh -n Gruvbox \
-      ${lib.optionalString (colorVariants != [ ]) "-c " + toString colorVariants} \
-      ${lib.optionalString (sizeVariants != [ ]) "-s " + toString sizeVariants} \
-      ${lib.optionalString (themeVariants != [ ]) "-t " + toString themeVariants} \
-      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
-      -d "$out/share/themes"
-      cd ../icons
-      ${lib.optionalString (iconVariants != [ ]) ''
-        mkdir -p $out/share/icons
-        cp -a ${toString (map (v: "Gruvbox-${v}") iconVariants)} $out/share/icons/
-      ''}
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "GTK theme based on the Gruvbox colour palette";
-      homepage = "https://github.com/Fausto-Korpsvart/Gruvbox-GTK-Theme";
-      license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [
-        luftmensch-luftmensch
-      ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8fd00588fd1d..9011965e76ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1037,6 +1037,7 @@ mapAliases {
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+  gruvbox-gtk-theme = throw "'gruvbox-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gssdp = throw "'gssdp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using `gssdp_1_6` instead"; # Added 2026-06-07
