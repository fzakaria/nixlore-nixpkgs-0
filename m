From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/67] ubuntu-themes: remove
Date: Wed, 22 Jul 2026 15:58:02 +0000
Message-ID: <544598.patch.b0855da503f1@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/b0855da503f162443bc4627fd109dc60fc6df076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/ub/ubuntu-themes/package.nix | 78 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/ub/ubuntu-themes/package.nix

diff --git a/pkgs/by-name/ub/ubuntu-themes/package.nix b/pkgs/by-name/ub/ubuntu-themes/package.nix
deleted file mode 100644
index 0ef6f404c263..000000000000
--- a/pkgs/by-name/ub/ubuntu-themes/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  adwaita-icon-theme,
-  gtk-engine-murrine,
-  gtk3,
-  hicolor-icon-theme,
-  humanity-icon-theme,
-  python3Packages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ubuntu-themes";
-  version = "24.04";
-
-  src = fetchurl {
-    url = "https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/ubuntu-themes/${finalAttrs.version}-0ubuntu1/ubuntu-themes_${finalAttrs.version}.orig.tar.gz";
-    hash = "sha256-/SMwwDaSUe86SXNe7U9Sh7SzzlC4yOXVA+urAIxeDxk=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-    python3Packages.python
-  ];
-
-  propagatedBuildInputs = [
-    adwaita-icon-theme
-    humanity-icon-theme
-    hicolor-icon-theme
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  dontDropIconThemeCache = true;
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/themes
-    cp -a Ambiance $out/share/themes
-    cp -a Radiance $out/share/themes
-
-    mkdir -p $out/share/icons
-    cp -a LoginIcons        $out/share/icons
-    cp -a ubuntu-mobile     $out/share/icons
-    cp -a ubuntu-mono-dark  $out/share/icons
-    cp -a ubuntu-mono-light $out/share/icons
-
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-
-    mkdir -p $out/share/icons/hicolor/48x48/apps
-    cp -a distributor-logo.png $out/share/icons/hicolor/48x48/apps
-
-    runHook postInstall
-  '';
-
-  dontCheckForBrokenSymlinks = true;
-
-  meta = {
-    description = "Ubuntu monochrome and Suru icon themes, Ambiance and Radiance themes, and Ubuntu artwork";
-    homepage = "https://launchpad.net/ubuntu-themes";
-    license = with lib.licenses; [
-      cc-by-sa-40
-      gpl3
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cbc4bbd16170..bfe7d44f7b5e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2409,6 +2409,7 @@ mapAliases {
   typstfmt = throw "'typstfmt' has been removed due to lack of upstream maintenance, consider using 'typstyle' instead"; # Added 2025-10-26
   uade123 = throw "'uade123' has been renamed to/replaced by 'uade'"; # Converted to throw 2025-10-27
   uae = throw "'uae' has been removed due to lack of upstream maintenance. Consider using 'fsuae' instead."; # Added 2025-06-11
+  ubuntu-themes = throw "'ubuntu-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   ubuntu_font_family = throw "'ubuntu_font_family' has been renamed to/replaced by 'ubuntu-classic'"; # Converted to throw 2025-10-27
   udisks2 = udisks; # Added 2025-10-30
   ue4demos = throw "'ue4demos' has been removed because it is unmaintained"; # Added 2026-02-07
