From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/67] everforest-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:14 +0000
Message-ID: <544598.patch.4a68b971401e@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/4a68b971401e27eaffcbf82a5b9501d0e6db0383
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../fix-install-script.patch                  | 34 --------
 .../gtk3-remove-border-spacing.patch          | 12 ---
 .../ev/everforest-gtk-theme/package.nix       | 77 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 123 deletions(-)
 delete mode 100644 pkgs/by-name/ev/everforest-gtk-theme/fix-install-script.patch
 delete mode 100644 pkgs/by-name/ev/everforest-gtk-theme/gtk3-remove-border-spacing.patch
 delete mode 100644 pkgs/by-name/ev/everforest-gtk-theme/package.nix

diff --git a/pkgs/by-name/ev/everforest-gtk-theme/fix-install-script.patch b/pkgs/by-name/ev/everforest-gtk-theme/fix-install-script.patch
deleted file mode 100644
index 75634c5eb77a..000000000000
--- a/pkgs/by-name/ev/everforest-gtk-theme/fix-install-script.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From f9be45b024e29efa6082cdfe6f47ca6b1110f20a Mon Sep 17 00:00:00 2001
-From: poz <poz@poz.pet>
-Date: Fri, 9 Jan 2026 03:25:01 +0100
-Subject: [PATCH] fix install script
-
----
- themes/install.sh | 7 ++++++-
- 1 file changed, 6 insertions(+), 1 deletion(-)
-
-diff --git a/themes/install.sh b/themes/install.sh
-index 1dc573f1..b1657b62 100755
---- a/themes/install.sh
-+++ b/themes/install.sh
-@@ -130,6 +130,7 @@ install() {
- 	ln -s assets/no-events.svg no-events.svg
- 	ln -s assets/process-working.svg process-working.svg
- 	ln -s assets/no-notifications.svg no-notifications.svg
-+	cd - > /dev/null
- 
- 	# GTK2 Themes
- 	mkdir -p                                                                      		 "${THEME_DIR}/gtk-2.0"
-@@ -166,7 +167,11 @@ install() {
- 	cp -r "${SRC_DIR}/main/metacity-1/metacity-theme-3${window}${color}.xml"             "${THEME_DIR}/metacity-1/metacity-theme-3.xml"
- 	cp -r "${SRC_DIR}/assets/metacity-1/assets${window}"                                 "${THEME_DIR}/metacity-1/assets"
- 	cp -r "${SRC_DIR}/assets/metacity-1/thumbnail${ELSE_DARK:-}.png"                     "${THEME_DIR}/metacity-1/thumbnail.png"
--	cd "${THEME_DIR}/metacity-1" && ln -s metacity-theme-3.xml metacity-theme-1.xml && ln -s metacity-theme-3.xml metacity-theme-2.xml
-+
-+	cd "${THEME_DIR}/metacity-1"
-+	ln -s metacity-theme-3.xml metacity-theme-1.xml
-+	ln -s metacity-theme-3.xml metacity-theme-2.xml
-+	cd - > /dev/null
- 
- 	# XFWM4 Themes
- 	mkdir -p                                                                             "${THEME_DIR}/xfwm4"
diff --git a/pkgs/by-name/ev/everforest-gtk-theme/gtk3-remove-border-spacing.patch b/pkgs/by-name/ev/everforest-gtk-theme/gtk3-remove-border-spacing.patch
deleted file mode 100644
index 9efb115de101..000000000000
--- a/pkgs/by-name/ev/everforest-gtk-theme/gtk3-remove-border-spacing.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/themes/src/sass/gtk/_common-3.0.scss b/themes/src/sass/gtk/_common-3.0.scss
-index 4148a1b4..735905e9 100644
---- a/themes/src/sass/gtk/_common-3.0.scss
-+++ b/themes/src/sass/gtk/_common-3.0.scss
-@@ -1119,7 +1119,6 @@ dropdown {
- 
- 	> button > box {
- 		border-radius: 0 $modal-radius $modal-radius 0;
--		border-spacing: $space-size;
- 
- 		> stack > row.activatable {
- 			&:hover,
diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
deleted file mode 100644
index 8f49570534e1..000000000000
--- a/pkgs/by-name/ev/everforest-gtk-theme/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  gtk3,
-  sassc,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "everforest-gtk-theme";
-  version = "0-unstable-2025-10-23";
-
-  src = fetchFromGitHub {
-    owner = "Fausto-Korpsvart";
-    repo = "Everforest-GTK-Theme";
-    rev = "9b8be4d6648ae9eaae3dd550105081f8c9054825";
-    hash = "sha256-XHO6NoXJwwZ8gBzZV/hJnVq5BvkEKYWvqLBQT00dGdE=";
-  };
-
-  patches = [
-    # remove when merged
-    # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/34
-    ./fix-install-script.patch
-    # remove when merged
-    # https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/pull/35
-    ./gtk3-remove-border-spacing.patch
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  buildInputs = [
-    gnome-themes-extra
-  ];
-
-  nativeBuildInputs = [
-    gtk3
-    sassc
-  ];
-
-  dontBuild = true;
-  dontFixup = true;
-  dontDropIconThemeCache = true;
-
-  postPatch = ''
-    patchShebangs themes/install.sh
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/share/"{themes,icons}
-
-    cp -a icons/* "$out/share/icons/"
-
-    for theme in "$out/share/icons/"*; do
-      gtk-update-icon-cache "$theme"
-    done
-
-    cd themes
-    ./install.sh --name Everforest --theme all --dest "$out/share/themes"
-    cd ..
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Everforest colour palette for GTK";
-    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6cd37d06f655..0d18320f1ab4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -780,6 +780,7 @@ mapAliases {
   ethercalc = throw "'ethercalc' has been removed from nixpkgs as the project was old, unmaintained, and could not be packaged well in nixpkgs"; # Added 2025-11-28
   ethersync = warnAlias "'ethersync' has been renamed to 'teamtype'" teamtype; # Added 2025-10-31
   eureka-ideas = throw "'eureka-ideas' has been removed as it has been unmaintained upstream since April 2023"; # Added 2026-02-07
+  everforest-gtk-theme = throw "'everforest-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   everspace = throw "'everspace' has been removed, as it relies on gtk2 libraries"; # Added 2026-06-15
   evolve-core = throw "'evolve-core' has been removed, as it hindered the removal of flutter329"; # Added 2026-01-25
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
