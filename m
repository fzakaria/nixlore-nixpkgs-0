From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] wayfirePlugins.wwp-switcher: remove
Date: Sun, 09 Nov 2025 13:42:26 +0000
Message-ID: <460056.patch.bfa23cd37ec0@nixpkgs.nixlore.dev>
In-Reply-To: <460056@nixpkgs.nixlore.dev>
References: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056/commits/bfa23cd37ec0541e238a3916ccbd7ed3c2cad418
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will also FTBFS with Wayfire 0.10.
---
 .../window-managers/wayfire/plugins.nix       |  2 +-
 .../window-managers/wayfire/wwp-switcher.nix  | 58 -------------------
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/wayfire/wwp-switcher.nix

diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index e2c81e41505d..6e353026e1c1 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -14,11 +14,11 @@ lib.makeScope pkgs.newScope (
     wcm = callPackage ./wcm.nix { };
     wf-shell = callPackage ./wf-shell.nix { };
     windecor = callPackage ./windecor.nix { };
-    wwp-switcher = callPackage ./wwp-switcher.nix { };
   }
 )
 // lib.optionalAttrs config.allowAliases {
   firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
   focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra";
   wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra";
+  wwp-switcher = throw "wayfirePlugins.wwp-switcher has been removed as it is unmaintained";
 }
diff --git a/pkgs/applications/window-managers/wayfire/wwp-switcher.nix b/pkgs/applications/window-managers/wayfire/wwp-switcher.nix
deleted file mode 100644
index afe50faba5b5..000000000000
--- a/pkgs/applications/window-managers/wayfire/wwp-switcher.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  meson,
-  ninja,
-  pkg-config,
-  wayfire,
-  libxkbcommon,
-  libGL,
-  libinput,
-  gtk3,
-  glibmm,
-  xcbutilwm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wwp-switcher";
-  version = "0-unstable-2024-07-23";
-
-  src = fetchFromGitHub {
-    owner = "wb9688";
-    repo = "wwp-switcher";
-    rev = "d0cd97534a2a6355697efecb7bcf8f85f5dc4b5b";
-    hash = "sha256-cU8INUb+JXlSCM7cAOUBU7z7W0IM6pAGN0izGdFYntc=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    wayfire
-    libxkbcommon
-    libGL
-    libinput
-    gtk3
-    glibmm
-    xcbutilwm
-  ];
-
-  env = {
-    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/wb9688/wwp-switcher";
-    description = "Plugin to switch active window";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wineee ];
-    inherit (wayfire.meta) platforms;
-  };
-})
