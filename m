From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/67] graphite-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:17 +0000
Message-ID: <544598.patch.2604a1bbe590@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/2604a1bbe590a584dab9f6f48fa24448810cfc80
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../by-name/gr/graphite-gtk-theme/package.nix | 128 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 128 deletions(-)
 delete mode 100644 pkgs/by-name/gr/graphite-gtk-theme/package.nix

diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
deleted file mode 100644
index a8fa671fa15f..000000000000
--- a/pkgs/by-name/gr/graphite-gtk-theme/package.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gitUpdater,
-  gtk-engine-murrine,
-  jdupes,
-  sassc,
-  themeVariants ? [ ], # default: blue
-  colorVariants ? [ ], # default: all
-  sizeVariants ? [ ], # default: standard
-  tweaks ? [ ],
-  wallpapers ? false,
-  withGrub ? false,
-  grubScreens ? [ ], # default: 1080p
-}:
-
-let
-  pname = "graphite-gtk-theme";
-
-in
-lib.checkListOfEnum "${pname}: theme variants"
-  [
-    "default"
-    "purple"
-    "pink"
-    "red"
-    "orange"
-    "yellow"
-    "green"
-    "teal"
-    "blue"
-    "all"
-  ]
-  themeVariants
-  lib.checkListOfEnum
-  "${pname}: color variants"
-  [ "standard" "light" "dark" ]
-  colorVariants
-  lib.checkListOfEnum
-  "${pname}: size variants"
-  [ "standard" "compact" ]
-  sizeVariants
-  lib.checkListOfEnum
-  "${pname}: tweaks"
-  [
-    "nord"
-    "black"
-    "darker"
-    "rimless"
-    "normal"
-    "float"
-    "colorful"
-  ]
-  tweaks
-  lib.checkListOfEnum
-  "${pname}: grub screens"
-  [ "1080p" "2k" "4k" ]
-  grubScreens
-
-  stdenvNoCC.mkDerivation
-  rec {
-    inherit pname;
-    version = "2025-07-06";
-
-    src = fetchFromGitHub {
-      owner = "vinceliuice";
-      repo = "graphite-gtk-theme";
-      rev = version;
-      hash = "sha256-TOIpQTYg+1DX/Tq5BMygxbUC0NpzPWBGDtOnnT55c1w=";
-    };
-
-    nativeBuildInputs = [
-      jdupes
-      sassc
-    ];
-
-    propagatedUserEnvPkgs = [
-      gtk-engine-murrine
-    ];
-
-    postPatch = ''
-      patchShebangs install.sh wallpaper/install-wallpapers.sh
-
-      substituteInPlace wallpaper/install-wallpapers.sh \
-       --replace-fail /usr/share $out/share \
-       --replace-fail '[[ "$UID" -eq "$ROOT_UID" ]]' true
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      name= ./install.sh \
-        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
-        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
-        ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
-        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
-        --dest $out/share/themes
-
-      ${lib.optionalString wallpapers "sh -x wallpaper/install-wallpapers.sh"}
-
-      ${lib.optionalString withGrub ''
-        (
-        cd other/grub2
-
-        patchShebangs install.sh
-
-        ./install.sh --justcopy --dest $out/share/grub/themes \
-          ${lib.optionalString (builtins.elem "nord" tweaks) "--theme nord"} \
-          ${lib.optionalString (grubScreens != [ ]) "--screen " + toString grubScreens}
-        )
-      ''}
-
-      jdupes --quiet --link-soft --recurse $out/share
-
-      runHook postInstall
-    '';
-
-    passthru.updateScript = gitUpdater { };
-
-    meta = {
-      description = "Flat Gtk+ theme based on Elegant Design";
-      homepage = "https://github.com/vinceliuice/Graphite-gtk-theme";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.unix;
-      maintainers = [ lib.maintainers.romildo ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0d2d6f5a4bf3..1689374129f2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1031,6 +1031,7 @@ mapAliases {
   gradleGen = throw "'gradleGen' has been moved to `gradle-packages.mkGradle`."; # Added 2025-11-02
   grafana_reporter = throw "'grafana_reporter' has been renamed to/replaced by 'grafana-reporter'"; # Converted to throw 2025-10-27
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
+  graphite-gtk-theme = throw "'graphite-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
