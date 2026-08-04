From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchis-theme: re-add without murrine
Date: Tue, 04 Aug 2026 17:03:50 +0000
Message-ID: <549215.patch.d3151ff5f90e@nixpkgs.nixlore.dev>
In-Reply-To: <549215@nixpkgs.nixlore.dev>
References: <549215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549215/commits/d3151ff5f90e55a1266d5a91fcdf06b2c06712f7
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts 376d9eec93f8c48ec85c18ab083c7436a644ee14 and just removes the
dependency on murrine, since the theme works fine without it.
---
 pkgs/by-name/or/orchis-theme/package.nix | 79 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  1 -
 2 files changed, 79 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/or/orchis-theme/package.nix

diff --git a/pkgs/by-name/or/orchis-theme/package.nix b/pkgs/by-name/or/orchis-theme/package.nix
new file mode 100644
index 000000000000..9e216ff3410b
--- /dev/null
+++ b/pkgs/by-name/or/orchis-theme/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  gnome-themes-extra,
+  sassc,
+  border-radius ? null, # Suggested: 2 < value < 16
+  tweaks ? [ ], # can be "solid" "compact" "black" "primary" "macos" "submenu" "nord|dracula"
+  withWallpapers ? false,
+}:
+
+let
+  pname = "orchis-theme";
+
+  validTweaks = [
+    "solid"
+    "compact"
+    "black"
+    "primary"
+    "macos"
+    "submenu"
+    "nord"
+    "dracula"
+  ];
+
+  nordXorDracula =
+    with builtins;
+    lib.assertMsg (!(elem "nord" tweaks) || !(elem "dracula" tweaks)) ''
+      ${pname}: dracula and nord cannot be mixed. Tweaks ${toString tweaks}
+    '';
+in
+
+assert nordXorDracula;
+lib.checkListOfEnum "${pname}: theme tweaks" validTweaks tweaks
+
+  stdenvNoCC.mkDerivation
+  rec {
+    inherit pname;
+    version = "2025-04-25";
+
+    src = fetchFromGitHub {
+      repo = "Orchis-theme";
+      owner = "vinceliuice";
+      rev = version;
+      hash = "sha256-+2/CsgJ+rdDpCp+r5B/zys3PtFgtnu+ohTEUOtJNd1Y=";
+    };
+
+    nativeBuildInputs = [
+      gtk3
+      sassc
+    ];
+
+    buildInputs = [ gnome-themes-extra ];
+
+    preInstall = ''
+      mkdir -p $out/share/themes
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      bash install.sh -d $out/share/themes -t all \
+        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
+        ${lib.optionalString (border-radius != null) ("--round " + toString border-radius + "px")}
+      ${lib.optionalString withWallpapers ''
+        mkdir -p $out/share/backgrounds
+        cp src/wallpaper/{1080p,2k,4k}.jpg $out/share/backgrounds
+      ''}
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Material Design theme for GNOME/GTK based desktop environments";
+      homepage = "https://github.com/vinceliuice/Orchis-theme";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.linux;
+      maintainers = [ lib.maintainers.ncfavier ];
+    };
+  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc782afb30f3..209263aac22e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1840,7 +1840,6 @@ mapAliases {
   openzwave = throw "openzwave was removed because upstream is no longer maintained. Consider using zwave-js-server"; # Added 2026-05-14
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
-  orchis-theme = throw "'orchis-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   orion = throw "'orion' was removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-22
   orogene = throw "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"; # Added 2025-10-24
   ortp = throw "'ortp' has been moved to 'linphonePackages.ortp'"; # Added 2025-09-20
