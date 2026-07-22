From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/67] tokyonight-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:58:00 +0000
Message-ID: <544598.patch.659574ec9405@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/659574ec9405f015bfdf35bd258e586b00d9f7fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../to/tokyonight-gtk-theme/package.nix       | 126 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 126 deletions(-)
 delete mode 100644 pkgs/by-name/to/tokyonight-gtk-theme/package.nix

diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
deleted file mode 100644
index 9fba06147400..000000000000
--- a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gnome-shell,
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
-  pname = "tokyonight-gtk-theme";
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
-    "moon"
-    "storm"
-    "black"
-    "float"
-    "outline"
-    "macos"
-  ];
-  iconVariantList = [
-    "Dark-Cyan"
-    "Dark"
-    "Light"
-    "Moon"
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
-      repo = "Tokyonight-GTK-Theme";
-      rev = "6c340e058e84c1975a038a8e5d1e384477225dc0";
-      hash = "sha256-7H2n9wTaW8Db1RejWK071ITV1j5KIuzfql0Tx9WT6zM=";
-    };
-
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-    nativeBuildInputs = [
-      gnome-shell
-      sassc
-    ];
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
-      ./install.sh -n Tokyonight \
-      ${lib.optionalString (colorVariants != [ ]) "-c " + toString colorVariants} \
-      ${lib.optionalString (sizeVariants != [ ]) "-s " + toString sizeVariants} \
-      ${lib.optionalString (themeVariants != [ ]) "-t " + toString themeVariants} \
-      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
-      -d "$out/share/themes"
-      cd ../icons
-      ${lib.optionalString (iconVariants != [ ]) ''
-        mkdir -p $out/share/icons
-        cp -a ${toString (map (v: "Tokyonight-${v}") iconVariants)} $out/share/icons/
-      ''}
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "GTK theme based on the Tokyo Night colour palette";
-      homepage = "https://github.com/Fausto-Korpsvart/Tokyonight-GTK-Theme";
-      license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [
-        garaiza-93
-      ];
-      platforms = lib.platforms.unix;
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8b7af1c4e3eb..cbc4bbd16170 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2371,6 +2371,7 @@ mapAliases {
   tlaplusToolbox = tlaplus-toolbox; # Added 2025-08-21
   tm = throw "'tm' has been removed as it is broken and hasn't been maintained upstream since 2014"; # Added 2026-05-05
   tokyo-night-gtk = throw "'tokyo-night-gtk' has been renamed to/replaced by 'tokyonight-gtk-theme'"; # Converted to throw 2025-10-27
+  tokyonight-gtk-theme = throw "'tokyonight-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   tomcat_connectors = throw "'tomcat_connectors' has been renamed to/replaced by 'apacheHttpdPackages.mod_jk'"; # Converted to throw 2025-10-27
   tooling-language-server = deputy; # Added 2025-06-22
   tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
