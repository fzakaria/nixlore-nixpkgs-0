From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wayfirePlugins.firedecor: Remove
Date: Wed, 03 Sep 2025 13:39:08 +0000
Message-ID: <439858.patch.d864446d8aae@nixpkgs.nixlore.dev>
In-Reply-To: <439858@nixpkgs.nixlore.dev>
References: <439858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439858/commits/d864446d8aaed62100780ba93a708175ada1bffe
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will also FTBFS with wayfire 0.10.
---
 .../window-managers/wayfire/firedecor.nix     | 66 -------------------
 .../window-managers/wayfire/plugins.nix       | 10 ++-
 2 files changed, 8 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/wayfire/firedecor.nix

diff --git a/pkgs/applications/window-managers/wayfire/firedecor.nix b/pkgs/applications/window-managers/wayfire/firedecor.nix
deleted file mode 100644
index f0fbd1f85cd1..000000000000
--- a/pkgs/applications/window-managers/wayfire/firedecor.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  boost,
-  glib,
-  libGL,
-  libinput,
-  librsvg,
-  libxkbcommon,
-  udev,
-  wayfire,
-  xcbutilwm,
-  mate,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "firedecor";
-  version = "2023-10-23";
-
-  src = fetchFromGitHub {
-    owner = "mntmn";
-    repo = "Firedecor";
-    rev = finalAttrs.version;
-    hash = "sha256-7or8HkmIZnLpXEZzUhJ3u8SIPfIQFgn32Ju/5OzK06Y=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    glib
-    libGL
-    libinput
-    librsvg
-    libxkbcommon
-    udev
-    wayfire
-    xcbutilwm
-  ];
-
-  postPatch = ''
-    substituteInPlace src/firedecor-theme.cpp \
-      --replace-fail "/usr/share" "/run/current-system/sw/share"
-  '';
-
-  env = {
-    PKG_CONFIG_WAYFIRE_PLUGINDIR = "${placeholder "out"}/lib/wayfire";
-    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/mntmn/Firedecor";
-    description = "Advanced window decoration plugin for the Wayfire window manager";
-    license = licenses.mit;
-    inherit (mate.mate-wayland-session.meta) teams;
-    inherit (wayfire.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index 5675e53b7e33..d456058c245c 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -1,4 +1,8 @@
-{ lib, pkgs }:
+{
+  config,
+  lib,
+  pkgs,
+}:
 
 lib.makeScope pkgs.newScope (
   self:
@@ -6,7 +10,6 @@ lib.makeScope pkgs.newScope (
     inherit (self) callPackage;
   in
   {
-    firedecor = callPackage ./firedecor.nix { };
     focus-request = callPackage ./focus-request.nix { };
     wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
     wayfire-shadows = callPackage ./wayfire-shadows.nix { };
@@ -16,3 +19,6 @@ lib.makeScope pkgs.newScope (
     wwp-switcher = callPackage ./wwp-switcher.nix { };
   }
 )
+// lib.optionalAttrs config.allowAliases {
+  firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
+}
