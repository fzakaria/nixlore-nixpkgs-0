From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-photos: drop
Date: Thu, 27 Aug 2026 19:16:53 +0000
Message-ID: <557131.patch.6c178be3a614@nixpkgs.nixlore.dev>
In-Reply-To: <557131@nixpkgs.nixlore.dev>
References: <557131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557131/commits/6c178be3a6149239bfd28ab2972ccc2471bbe0b4
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was archived upstream [1], image editing is broken, and its
installed tests are failing [2].

[1] https://gitlab.gnome.org/Archive/gnome-photos
[2] https://hydra.nixos.org/build/343716881
---
 nixos/tests/installed-tests/default.nix       |   1 -
 nixos/tests/installed-tests/gnome-photos.nix  |  38 ------
 .../gnome-photos/installed-tests-path.patch   |  23 ----
 pkgs/by-name/gn/gnome-photos/package.nix      | 128 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 5 files changed, 1 insertion(+), 190 deletions(-)
 delete mode 100644 nixos/tests/installed-tests/gnome-photos.nix
 delete mode 100644 pkgs/by-name/gn/gnome-photos/installed-tests-path.patch
 delete mode 100644 pkgs/by-name/gn/gnome-photos/package.nix

diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
index d8468fcf2e1b..926722bcdeea 100644
--- a/nixos/tests/installed-tests/default.nix
+++ b/nixos/tests/installed-tests/default.nix
@@ -102,7 +102,6 @@ in
   geocode-glib = callInstalledTest ./geocode-glib.nix { };
   gjs = callInstalledTest ./gjs.nix { };
   glib-networking = callInstalledTest ./glib-networking.nix { };
-  gnome-photos = callInstalledTest ./gnome-photos.nix { };
   graphene = callInstalledTest ./graphene.nix { };
   gsconnect = callInstalledTest ./gsconnect.nix { };
   json-glib = callInstalledTest ./json-glib.nix { };
diff --git a/nixos/tests/installed-tests/gnome-photos.nix b/nixos/tests/installed-tests/gnome-photos.nix
deleted file mode 100644
index ded6edcaf45e..000000000000
--- a/nixos/tests/installed-tests/gnome-photos.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ pkgs, makeInstalledTest, ... }:
-
-makeInstalledTest {
-  tested = pkgs.gnome-photos;
-
-  withX11 = true;
-
-  testConfig = {
-    programs.dconf.enable = true;
-    services.gnome.at-spi2-core.enable = true; # needed for dogtail
-    environment.systemPackages = with pkgs; [
-      # gsettings tool with access to gsettings-desktop-schemas
-      (stdenv.mkDerivation {
-        name = "desktop-gsettings";
-        dontUnpack = true;
-        nativeBuildInputs = [
-          glib
-          wrapGAppsHook3
-        ];
-        buildInputs = [ gsettings-desktop-schemas ];
-        installPhase = ''
-          runHook preInstall
-          mkdir -p $out/bin
-          ln -s ${glib.bin}/bin/gsettings $out/bin/desktop-gsettings
-          runHook postInstall
-        '';
-      })
-    ];
-    services.dbus.packages = with pkgs; [ gnome-photos ];
-  };
-
-  preTestScript = ''
-    # dogtail needs accessibility enabled
-    machine.succeed(
-        "desktop-gsettings set org.gnome.desktop.interface toolkit-accessibility true 2>&1"
-    )
-  '';
-}
diff --git a/pkgs/by-name/gn/gnome-photos/installed-tests-path.patch b/pkgs/by-name/gn/gnome-photos/installed-tests-path.patch
deleted file mode 100644
index 218108328dd8..000000000000
--- a/pkgs/by-name/gn/gnome-photos/installed-tests-path.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/meson.build b/meson.build
-index dee932dc..f8851913 100644
---- a/meson.build
-+++ b/meson.build
-@@ -16,8 +16,8 @@
- photos_docdir = join_paths(photos_datadir, 'doc', meson.project_name())
- photos_libdir = join_paths(photos_prefix, get_option('libdir'), meson.project_name())
- 
--photos_installed_test_metadir = join_paths(photos_datadir, 'installed-tests', meson.project_name())
--photos_installed_test_execdir = join_paths(photos_libexecdir, 'installed-tests', meson.project_name())
-+photos_installed_test_metadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
-+photos_installed_test_execdir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
- 
- photos_namespace = 'org.gnome.Photos'
- 
-diff --git a/meson_options.txt b/meson_options.txt
-index f34b5cc0..8e09970b 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -1,2 +1,3 @@
- option('dogtail', type: 'boolean', value: true, description: 'test using dogtail')
- option('installed_tests', type: 'boolean', value: false, description: 'Enable installation of some test cases')
-+option('installed_test_prefix', type: 'string', value: '', description: 'Prefix for installed tests')
diff --git a/pkgs/by-name/gn/gnome-photos/package.nix b/pkgs/by-name/gn/gnome-photos/package.nix
deleted file mode 100644
index 71e941abef91..000000000000
--- a/pkgs/by-name/gn/gnome-photos/package.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  at-spi2-core,
-  babl,
-  dbus,
-  desktop-file-utils,
-  dleyna,
-  gdk-pixbuf,
-  gegl,
-  geocode-glib_2,
-  gettext,
-  gexiv2,
-  glib,
-  gnome-online-accounts,
-  gnome,
-  gobject-introspection,
-  gsettings-desktop-schemas,
-  gtk3,
-  itstool,
-  libdazzle,
-  libportal-gtk3,
-  libhandy,
-  libxml2,
-  meson,
-  ninja,
-  nixosTests,
-  pkg-config,
-  python3,
-  tinysparql,
-  localsearch,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-photos";
-  version = "44.0";
-
-  outputs = [
-    "out"
-    "installedTests"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-photos/${lib.versions.major version}/gnome-photos-${version}.tar.xz";
-    sha256 = "544hA5fTxigJxs1VIdpuzLShHd6lvyr4YypH9Npcgp4=";
-  };
-
-  patches = [
-    ./installed-tests-path.patch
-  ];
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    gettext
-    gobject-introspection # for setup hook
-    glib # for setup hook
-    itstool
-    libxml2
-    meson
-    ninja
-    pkg-config
-    (python3.withPackages (
-      pkgs: with pkgs; [
-        dogtail
-        pygobject3
-        pyatspi
-      ]
-    ))
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    babl
-    dbus
-    dleyna
-    gdk-pixbuf
-    gegl
-    geocode-glib_2
-    gexiv2
-    glib
-    gnome-online-accounts
-    gsettings-desktop-schemas
-    gtk3
-    libdazzle
-    libportal-gtk3
-    libhandy
-    tinysparql
-    localsearch # For 'org.freedesktop.Tracker.Miner.Files' GSettings schema
-
-    at-spi2-core # for tests
-  ];
-
-  mesonFlags = [
-    "-Dinstalled_tests=true"
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
-  ];
-
-  postPatch = ''
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-    patchShebangs tests/basic.py
-  '';
-
-  postFixup = ''
-    wrapGApp "${placeholder "installedTests"}/libexec/installed-tests/gnome-photos/basic.py"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-    };
-
-    tests = {
-      installed-tests = nixosTests.installed-tests.gnome-photos;
-    };
-  };
-
-  meta = {
-    description = "Access, organize and share your photos";
-    mainProgram = "gnome-photos";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-photos";
-    license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6452d66cee02..7bbffec14685 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1030,6 +1030,7 @@ mapAliases {
   gnome-icon-theme = throw "'gnome-icon-theme' has been removed because it is unmaintained upstream and depends on GTK 2."; # Added 2026-07-22
   gnome-nettool = throw "'gnome-nettool' has been removed as it was archived upstream"; # Added 2026-08-11
   gnome-passwordsafe = throw "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'"; # Converted to throw 2025-10-27
+  gnome-photos = throw "'gnome-photos' has been removed as it was archived upstream and image editing was broken. Consider using 'loupe' or 'shotwell' instead."; # Added 2026-08-27
   gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
   gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
   gnome-settings-daemon46 = throw "'gnome-settings-daemon46' has been removed, no longer used by Pantheon"; # Added 2026-01-24
