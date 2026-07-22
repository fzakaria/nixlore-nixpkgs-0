From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/67] magnetic-catppuccin-gtk: remove
Date: Wed, 22 Jul 2026 15:57:26 +0000
Message-ID: <544598.patch.ce5d2038330a@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/ce5d2038330a3196a1f0f7dc6d0664e0671bf4fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../ma/magnetic-catppuccin-gtk/package.nix    | 118 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 118 deletions(-)
 delete mode 100644 pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix

diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
deleted file mode 100644
index 8c3580076fcb..000000000000
--- a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtk-engine-murrine,
-  jdupes,
-  sassc,
-  accent ? [ "default" ],
-  shade ? "dark",
-  size ? "standard",
-  tweaks ? [ ],
-}:
-let
-  validAccents = [
-    "default"
-    "blue"
-    "flamingo"
-    "green"
-    "grey"
-    "lavender"
-    "maroon"
-    "mauve"
-    "peach"
-    "pink"
-    "red"
-    "rosewater"
-    "sapphire"
-    "sky"
-    "teal"
-    "yellow"
-    "all"
-  ];
-  validShades = [
-    "light"
-    "dark"
-  ];
-  validSizes = [
-    "standard"
-    "compact"
-  ];
-  validTweaks = [
-    "frappe"
-    "macchiato"
-    "black"
-    "float"
-    "outline"
-    "macos"
-  ];
-
-  single = x: lib.optional (x != null) x;
-  pname = "Catppuccin-GTK";
-in
-lib.checkListOfEnum "${pname} Valid theme accent(s)" validAccents accent lib.checkListOfEnum
-  "${pname} Valid shades"
-  validShades
-  (single shade)
-  lib.checkListOfEnum
-  "${pname} Valid sizes"
-  validSizes
-  (single size)
-  lib.checkListOfEnum
-  "${pname} Valid tweaks"
-  validTweaks
-  tweaks
-
-  stdenv.mkDerivation
-  {
-    pname = "magnetic-${lib.toLower pname}";
-    version = "0-unstable-2026-01-15";
-
-    src = fetchFromGitHub {
-      owner = "Fausto-Korpsvart";
-      repo = "Catppuccin-GTK-Theme";
-      rev = "f25d8cf688d8f224f0ce396689ffcf5767eb647e";
-      hash = "sha256-W+NGyPnOEKoicJPwnftq26iP7jya1ZKq38lMjx/k9ss=";
-    };
-
-    nativeBuildInputs = [
-      jdupes
-      sassc
-    ];
-
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-    postPatch = ''
-      find -name "*.sh" -print0 | while IFS= read -r -d ''' file; do
-        patchShebangs "$file"
-      done
-    '';
-
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/themes
-
-      ./themes/install.sh \
-        --name ${pname} \
-        ${toString (map (x: "--theme " + x) accent)} \
-        ${lib.optionalString (shade != null) ("--color " + shade)} \
-        ${lib.optionalString (size != null) ("--size " + size)} \
-        ${toString (map (x: "--tweaks " + x) tweaks)} \
-        --dest $out/share/themes
-
-      jdupes --quiet --link-soft --recurse $out/share
-
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "GTK Theme with Catppuccin colour scheme";
-      homepage = "https://github.com/Fausto-Korpsvart/Catppuccin-GTK-Theme";
-      license = lib.licenses.gpl3Only;
-      maintainers = with lib.maintainers; [ icy-thought ];
-      platforms = lib.platforms.all;
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6666034af7dc..e0907dfb1972 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1532,6 +1532,7 @@ mapAliases {
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magma_2_7_2 = throw "'magma_2_7_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
+  magnetic-catppuccin-gtk = throw "'magnetic-catppuccin-gtk' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   magpie = throw "'magpie' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
   maia-icon-theme = throw "'maia-icon-theme' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   mailcore2 = throw "'mailcore2' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
