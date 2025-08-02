From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/59] latte-dock: drop
Date: Sat, 02 Aug 2025 07:02:28 +0000
Message-ID: <430298.patch.926cc0bb3728@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/926cc0bb37289e75f03f6742f849469291c4d55a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 .../latte-dock/0001-Disable-autostart.patch   | 34 ---------
 pkgs/applications/misc/latte-dock/default.nix | 75 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 1 insertion(+), 111 deletions(-)
 delete mode 100644 pkgs/applications/misc/latte-dock/0001-Disable-autostart.patch
 delete mode 100644 pkgs/applications/misc/latte-dock/default.nix

diff --git a/pkgs/applications/misc/latte-dock/0001-Disable-autostart.patch b/pkgs/applications/misc/latte-dock/0001-Disable-autostart.patch
deleted file mode 100644
index a639b465c92c..000000000000
--- a/pkgs/applications/misc/latte-dock/0001-Disable-autostart.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From ad3f083de2dca2b2c5189430d33a78acfbd9d694 Mon Sep 17 00:00:00 2001
-From: Lana Black <lanablack@amok.cc>
-Date: Wed, 8 Jun 2022 12:42:31 +0000
-Subject: [PATCH] Disable autostart.
-
----
- app/settings/universalsettings.cpp | 11 -----------
- 1 file changed, 11 deletions(-)
-
-diff --git a/app/settings/universalsettings.cpp b/app/settings/universalsettings.cpp
-index c95371db..4efd3ffe 100644
---- a/app/settings/universalsettings.cpp
-+++ b/app/settings/universalsettings.cpp
-@@ -74,17 +74,6 @@ UniversalSettings::~UniversalSettings()
- 
- void UniversalSettings::load()
- {
--    //! check if user has set the autostart option
--    bool autostartUserSet = m_universalGroup.readEntry("userConfiguredAutostart", false);
--
--    if (!autostartUserSet && !autostart()) {
--        //! the first time the application is running and autostart is not set, autostart is enabled
--        //! and from now own it will not be recreated in the beginning
--
--        setAutostart(true);
--        m_universalGroup.writeEntry("userConfiguredAutostart", true);
--    }
--
-     //! init screen scales
-     m_screenScalesGroup = m_universalGroup.group("ScreenScales");
- 
--- 
-2.36.1
-
diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
deleted file mode 100644
index c7f6946926c7..000000000000
--- a/pkgs/applications/misc/latte-dock/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  karchive,
-  kwindowsystem,
-  qtx11extras,
-  kcrash,
-  knewstuff,
-  wayland-scanner,
-  plasma-framework,
-  plasma-wayland-protocols,
-  plasma-workspace,
-  plasma-desktop,
-  qtwayland,
-  wayland,
-  xorg,
-}:
-
-mkDerivation {
-  pname = "latte-dock";
-  version = "unstable-2024-01-31";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "plasma";
-    repo = "latte-dock";
-    rev = "131ee4d39ce8913b2de8f9a673903225345c7a38";
-    sha256 = "sha256-C1FvgkdxCzny+F6igS2YjsHOpkK34wl6je2tHlGQwU0=";
-  };
-
-  buildInputs = [
-    plasma-framework
-    plasma-wayland-protocols
-    qtwayland
-    xorg.libpthreadstubs
-    xorg.libXdmcp
-    xorg.libSM
-    wayland
-    plasma-workspace
-    plasma-desktop
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    cmake
-    karchive
-    kwindowsystem
-    qtx11extras
-    kcrash
-    knewstuff
-    wayland-scanner
-  ];
-
-  patches = [
-    ./0001-Disable-autostart.patch
-  ];
-
-  postInstall = ''
-    mkdir -p $out/etc/xdg/autostart
-    cp $out/share/applications/org.kde.latte-dock.desktop $out/etc/xdg/autostart
-  '';
-
-  meta = with lib; {
-    description = "Dock-style app launcher based on Plasma frameworks";
-    mainProgram = "latte-dock";
-    homepage = "https://invent.kde.org/plasma/latte-dock";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.ysndr ];
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 17d058342536..e2b3420761ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1040,6 +1040,7 @@ mapAliases {
   lanzaboote-tool = throw "lanzaboote-tool has been removed due to lack of integration maintenance with nixpkgs. Consider using the Nix expressions provided by https://github.com/nix-community/lanzaboote"; # Added 2025-07-23
   latencytop = throw "'latencytop' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   latinmodern-math = lmmath;
+  latte-dock = throw "'latte-dock' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lazarus-qt = lazarus-qt5; # Added 2024-12-25
   leafpad = throw "'leafpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-10-19
   ledger_agent = ledger-agent; # Added 2024-01-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1518a659a41e..386a6aaf61c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14719,8 +14719,6 @@ with pkgs;
 
   redshift-plasma-applet = libsForQt5.callPackage ../applications/misc/redshift-plasma-applet { };
 
-  latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
-
   ### SCIENCE/CHEMISTY
 
   avogadrolibs = libsForQt5.callPackage ../development/libraries/science/chemistry/avogadrolibs { };
