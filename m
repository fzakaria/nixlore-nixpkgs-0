From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/59] applet-window-appmenu: drop
Date: Sat, 02 Aug 2025 07:02:21 +0000
Message-ID: <430298.patch.97987134de94@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/97987134de940962a015258bd16ca6682e8df206
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 .../applet-window-appmenu/default.nix         | 55 -------------------
 pkgs/top-level/qt5-packages.nix               |  3 -
 2 files changed, 58 deletions(-)
 delete mode 100644 pkgs/development/libraries/applet-window-appmenu/default.nix

diff --git a/pkgs/development/libraries/applet-window-appmenu/default.nix b/pkgs/development/libraries/applet-window-appmenu/default.nix
deleted file mode 100644
index ea4507b52d0b..000000000000
--- a/pkgs/development/libraries/applet-window-appmenu/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  kcoreaddons,
-  kdeclarative,
-  kdecoration,
-  plasma-framework,
-  plasma-workspace,
-  libSM,
-  qtx11extras,
-  kwindowsystem,
-  libdbusmenu,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "applet-window-appmenu";
-  version = "unstable-2022-06-27";
-
-  src = fetchFromGitHub {
-    owner = "psifidotos";
-    repo = "applet-window-appmenu";
-    rev = "1de99c93b0004b80898081a1acfd1e0be807326a";
-    hash = "sha256-PLlZ2qgdge8o1mZOiPOXSmTQv1r34IUmWTmYFGEzNTI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kcoreaddons
-    kdeclarative
-    kdecoration
-    kwindowsystem
-    plasma-framework
-    plasma-workspace
-    libSM
-    qtx11extras
-    libdbusmenu
-  ];
-
-  meta = with lib; {
-    description = "Plasma 5 applet in order to show window menu in your panels";
-    homepage = "https://github.com/psifidotos/applet-window-appmenu";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ greydot ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 83054318af0c..1624ace0a2c0 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -118,9 +118,6 @@ makeScopeWithSplicing' {
 
         accounts-qt = callPackage ../development/libraries/accounts-qt { };
 
-
-        applet-window-appmenu = callPackage ../development/libraries/applet-window-appmenu { };
-
         applet-window-buttons = callPackage ../development/libraries/applet-window-buttons { };
 
         appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
