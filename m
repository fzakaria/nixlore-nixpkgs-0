From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/67] qogir-theme: remove
Date: Wed, 22 Jul 2026 15:57:50 +0000
Message-ID: <544598.patch.196b94d22f26@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/196b94d22f265af1b9f0a19543348e7e48974c0c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/qo/qogir-theme/package.nix | 94 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 94 deletions(-)
 delete mode 100644 pkgs/by-name/qo/qogir-theme/package.nix

diff --git a/pkgs/by-name/qo/qogir-theme/package.nix b/pkgs/by-name/qo/qogir-theme/package.nix
deleted file mode 100644
index 75c745d05691..000000000000
--- a/pkgs/by-name/qo/qogir-theme/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  gdk-pixbuf,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  jdupes,
-  librsvg,
-  sassc,
-  which,
-  themeVariants ? [ ], # default: blue
-  colorVariants ? [ ], # default: all
-  tweaks ? [ ],
-}:
-
-let
-  pname = "qogir-theme";
-
-in
-lib.checkListOfEnum "${pname}: theme variants" [ "default" "manjaro" "ubuntu" "all" ] themeVariants
-  lib.checkListOfEnum
-  "${pname}: color variants"
-  [ "standard" "light" "dark" ]
-  colorVariants
-  lib.checkListOfEnum
-  "${pname}: tweaks"
-  [ "image" "square" "round" ]
-  tweaks
-
-  stdenv.mkDerivation
-  rec {
-    inherit pname;
-    version = "2025-08-17";
-
-    src = fetchFromGitHub {
-      owner = "vinceliuice";
-      repo = "qogir-theme";
-      rev = version;
-      hash = "sha256-LS1BE2jR08/JW2+rixYhTmctAfK2yZVWIE4QnAX9PDQ=";
-    };
-
-    nativeBuildInputs = [
-      jdupes
-      sassc
-      which
-    ];
-
-    buildInputs = [
-      gdk-pixbuf # pixbuf engine for Gtk2
-      gnome-themes-extra # adwaita engine for Gtk2
-      librsvg # pixbuf loader for svg
-    ];
-
-    propagatedUserEnvPkgs = [
-      gtk-engine-murrine # murrine engine for Gtk2
-    ];
-
-    postPatch = ''
-      patchShebangs install.sh clean-old-theme.sh
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/themes
-
-      name= HOME="$TMPDIR" ./install.sh \
-        ${lib.optionalString (themeVariants != [ ]) "--theme " + toString themeVariants} \
-        ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
-        ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
-        --dest $out/share/themes
-
-      mkdir -p $out/share/doc/qogir-theme
-      cp -a src/firefox $out/share/doc/qogir-theme
-
-      rm $out/share/themes/*/{AUTHORS,COPYING}
-
-      jdupes --quiet --link-soft --recurse $out/share
-
-      runHook postInstall
-    '';
-
-    passthru.updateScript = gitUpdater { };
-
-    meta = {
-      description = "Flat Design theme for GTK based desktop environments";
-      homepage = "https://github.com/vinceliuice/Qogir-theme";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.unix;
-      maintainers = [ lib.maintainers.romildo ];
-    };
-  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2234af891c6a..811c448d1801 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2037,6 +2037,7 @@ mapAliases {
   qMasterPassword-wayland = warnAlias "'qMasterPassword-wayland' has been renamed to/replaced by 'qmasterpassword-wayland'" qmasterpassword-wayland; # Added 2026-02-01
   qmenumodel = warnAlias "'qmenumodel' has been renamed to 'libsForQt5.qmenumodel'" libsForQt5.qmenumodel; # Added 2026-03-26
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
+  qogir-theme = throw "'qogir-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
   qscintilla = throw "'qscintilla' has been renamed to/replaced by 'libsForQt5.qscintilla'"; # Converted to throw 2025-10-27
   qscintilla-qt6 = throw "'qscintilla-qt6' has been renamed to/replaced by 'qt6Packages.qscintilla'"; # Converted to throw 2025-10-27
