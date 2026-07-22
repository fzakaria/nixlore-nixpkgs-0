From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/67] sierra-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:52 +0000
Message-ID: <544598.patch.7b20f93597c0@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/7b20f93597c0d194387989a017efb266bc14f632
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/si/sierra-gtk-theme/package.nix | 85 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/si/sierra-gtk-theme/package.nix

diff --git a/pkgs/by-name/si/sierra-gtk-theme/package.nix b/pkgs/by-name/si/sierra-gtk-theme/package.nix
deleted file mode 100644
index 877f05723c95..000000000000
--- a/pkgs/by-name/si/sierra-gtk-theme/package.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gdk-pixbuf,
-  gtk-engine-murrine,
-  jdupes,
-  librsvg,
-  libxml2,
-  buttonVariants ? [ ], # default to all
-  colorVariants ? [ ], # default to all
-  opacityVariants ? [ ], # default to all
-  sizeVariants ? [ ], # default to all
-}:
-
-let
-  pname = "sierra-gtk-theme";
-in
-lib.checkListOfEnum "${pname}: button variants" [ "standard" "alt" ] buttonVariants
-  lib.checkListOfEnum
-  "${pname}: color variants"
-  [ "light" "dark" ]
-  colorVariants
-  lib.checkListOfEnum
-  "${pname}: opacity variants"
-  [ "standard" "solid" ]
-  opacityVariants
-  lib.checkListOfEnum
-  "${pname}: size variants"
-  [ "standard" "compact" ]
-  sizeVariants
-
-  stdenv.mkDerivation
-  {
-    inherit pname;
-    version = "unstable-2021-05-24";
-
-    src = fetchFromGitHub {
-      owner = "vinceliuice";
-      repo = "sierra-gtk-theme";
-      rev = "05899001c4fc2fec87c4d222cb3997c414e0affd";
-      sha256 = "174l5mryc34ma1r42pk6572c6i9hmzr9vj1a6w06nqz5qcfm1hds";
-    };
-
-    nativeBuildInputs = [
-      jdupes
-      libxml2
-    ];
-
-    buildInputs = [
-      gdk-pixbuf
-      librsvg
-    ];
-
-    propagatedUserEnvPkgs = [
-      gtk-engine-murrine
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      patchShebangs install.sh
-
-      mkdir -p $out/share/themes
-      name= ./install.sh --dest $out/share/themes \
-        ${lib.optionalString (buttonVariants != [ ]) "--alt " + toString buttonVariants} \
-        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
-        ${lib.optionalString (opacityVariants != [ ]) "--opacity " + toString opacityVariants} \
-        ${lib.optionalString (sizeVariants != [ ]) "--flat " + toString sizeVariants}
-
-      # Replace duplicate files with hardlinks to the first file in each
-      # set of duplicates, reducing the installed size in about 79%
-      jdupes -L -r $out/share
-
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "Mac OSX like theme for GTK based desktop environments";
-      homepage = "https://github.com/vinceliuice/Sierra-gtk-theme";
-      license = lib.licenses.gpl3;
-      platforms = lib.platforms.unix;
-      maintainers = [ lib.maintainers.romildo ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 355fbf607195..748722b052b7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2158,6 +2158,7 @@ mapAliases {
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  sierra-gtk-theme = throw "'sierra-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
   silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
