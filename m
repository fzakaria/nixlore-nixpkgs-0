From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/67] orchis-theme: remove
Date: Wed, 22 Jul 2026 15:57:46 +0000
Message-ID: <544598.patch.376d9eec93f8@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/376d9eec93f8c48ec85c18ab083c7436a644ee14
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/or/orchis-theme/package.nix | 82 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 82 deletions(-)
 delete mode 100644 pkgs/by-name/or/orchis-theme/package.nix

diff --git a/pkgs/by-name/or/orchis-theme/package.nix b/pkgs/by-name/or/orchis-theme/package.nix
deleted file mode 100644
index 9b60565a2cbd..000000000000
--- a/pkgs/by-name/or/orchis-theme/package.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  sassc,
-  border-radius ? null, # Suggested: 2 < value < 16
-  tweaks ? [ ], # can be "solid" "compact" "black" "primary" "macos" "submenu" "nord|dracula"
-  withWallpapers ? false,
-}:
-
-let
-  pname = "orchis-theme";
-
-  validTweaks = [
-    "solid"
-    "compact"
-    "black"
-    "primary"
-    "macos"
-    "submenu"
-    "nord"
-    "dracula"
-  ];
-
-  nordXorDracula =
-    with builtins;
-    lib.assertMsg (!(elem "nord" tweaks) || !(elem "dracula" tweaks)) ''
-      ${pname}: dracula and nord cannot be mixed. Tweaks ${toString tweaks}
-    '';
-in
-
-assert nordXorDracula;
-lib.checkListOfEnum "${pname}: theme tweaks" validTweaks tweaks
-
-  stdenvNoCC.mkDerivation
-  rec {
-    inherit pname;
-    version = "2025-04-25";
-
-    src = fetchFromGitHub {
-      repo = "Orchis-theme";
-      owner = "vinceliuice";
-      rev = version;
-      hash = "sha256-+2/CsgJ+rdDpCp+r5B/zys3PtFgtnu+ohTEUOtJNd1Y=";
-    };
-
-    nativeBuildInputs = [
-      gtk3
-      sassc
-    ];
-
-    buildInputs = [ gnome-themes-extra ];
-
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-    preInstall = ''
-      mkdir -p $out/share/themes
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      bash install.sh -d $out/share/themes -t all \
-        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
-        ${lib.optionalString (border-radius != null) ("--round " + toString border-radius + "px")}
-      ${lib.optionalString withWallpapers ''
-        mkdir -p $out/share/backgrounds
-        cp src/wallpaper/{1080p,2k,4k}.jpg $out/share/backgrounds
-      ''}
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "Material Design theme for GNOME/GTK based desktop environments";
-      homepage = "https://github.com/vinceliuice/Orchis-theme";
-      license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.linux;
-      maintainers = [ lib.maintainers.fufexan ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0a05e62cc611..4dd8ec1fccc5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1831,6 +1831,7 @@ mapAliases {
   openzwave = throw "openzwave was removed because upstream is no longer maintained. Consider using zwave-js-server"; # Added 2026-05-14
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
+  orchis-theme = throw "'orchis-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   orion = throw "'orion' was removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-22
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
