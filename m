From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/67] matrix-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:38 +0000
Message-ID: <544598.patch.80570166b795@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/80570166b795df1e5f2dac196b05c727ad62ef9a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/ma/matrix-gtk-theme/package.nix | 123 -------------------
 pkgs/top-level/aliases.nix                   |   1 +
 2 files changed, 1 insertion(+), 123 deletions(-)
 delete mode 100644 pkgs/by-name/ma/matrix-gtk-theme/package.nix

diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
deleted file mode 100644
index d41a5dc22ffa..000000000000
--- a/pkgs/by-name/ma/matrix-gtk-theme/package.nix
+++ /dev/null
@@ -1,123 +0,0 @@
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
-  pname = "matrix-gtk-theme";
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
-    "neo"
-    "trinity"
-    "black"
-    "float"
-    "outline"
-    "macos"
-  ];
-  iconVariantList = [
-    "Dark"
-    "Light"
-    "Sweet"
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
-    version = "0-unstable-2025-10-15";
-
-    src = fetchFromGitHub {
-      owner = "D3vil0p3r";
-      repo = "Matrix-GTK-Theme";
-      rev = "d76d8c69cb1fca0f050009ee5893c65954f3ddfe";
-      hash = "sha256-RJKHSBj33QR9ahkMd2HwG7FCUB8gtfTzIp0174TPHPE=";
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
-      ./install.sh -n Matrix \
-      ${lib.optionalString (colorVariants != [ ]) "-c " + toString colorVariants} \
-      ${lib.optionalString (sizeVariants != [ ]) "-s " + toString sizeVariants} \
-      ${lib.optionalString (themeVariants != [ ]) "-t " + toString themeVariants} \
-      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
-      -d "$out/share/themes"
-      cd ../icons
-      ${lib.optionalString (iconVariants != [ ]) ''
-        mkdir -p $out/share/icons
-        cp -a ${toString (map (v: "Matrix-${v}") iconVariants)} $out/share/icons/
-      ''}
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "GTK theme based on the Matrix colour palette";
-      homepage = "https://github.com/D3vil0p3r/Matrix-GTK-Theme";
-      license = lib.licenses.gpl3Plus;
-      maintainers = [ ];
-      platforms = lib.platforms.unix;
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9e8da0bb2056..f07e7d91077e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1565,6 +1565,7 @@ mapAliases {
   matomo_5 = throw "'matomo_5' has been renamed to/replaced by 'matomo'"; # Converted to throw 2025-10-27
   matrix-appservice-discord = throw "'matrix-appservice-discord' has been removed as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge 'mautrix-discord' instead"; # Added 2026-06-08
   matrix-appservice-slack = throw "'matrix-appservice-slack' has been removed, as it relies on Classic Slack Apps, which no longer exist, and is abandoned upstream"; # Added 2025-11-11
+  matrix-gtk-theme = throw "'matrix-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   matrix-synapse-tools.rust-synapse-compress-state = throw "'matrix-synapse-tools.rust-synapse-compress-state' has been renamed to/replaced by 'rust-synapse-compress-state'"; # Converted to throw 2025-10-27
   matrix-synapse-tools.synadm = throw "'matrix-synapse-tools.synadm' has been renamed to/replaced by 'synadm'"; # Converted to throw 2025-10-27
   mbedtls_2 = throw "'mbedtls_2' has been removed as it reached its end of life. Migrate to 'mbedtls'.";
