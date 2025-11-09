From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] wayfirePlugins.windecor: remove
Date: Sun, 09 Nov 2025 13:42:27 +0000
Message-ID: <460056.patch.64bfbd50173f@nixpkgs.nixlore.dev>
In-Reply-To: <460056@nixpkgs.nixlore.dev>
References: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056/commits/64bfbd50173f6e8e0c5912c4c4b3f35bd96dc9d3
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will also FTBFS with Wayfire 0.10.
---
 .../window-managers/wayfire/plugins.nix       |  2 +-
 .../window-managers/wayfire/windecor.nix      | 58 -------------------
 2 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/wayfire/windecor.nix

diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index 6e353026e1c1..4835e498c388 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -13,12 +13,12 @@ lib.makeScope pkgs.newScope (
     wayfire-plugins-extra = callPackage ./wayfire-plugins-extra.nix { };
     wcm = callPackage ./wcm.nix { };
     wf-shell = callPackage ./wf-shell.nix { };
-    windecor = callPackage ./windecor.nix { };
   }
 )
 // lib.optionalAttrs config.allowAliases {
   firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
   focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra";
   wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra";
+  windecor = throw "wayfirePlugins.windecor has been removed as it is unmaintained";
   wwp-switcher = throw "wayfirePlugins.wwp-switcher has been removed as it is unmaintained";
 }
diff --git a/pkgs/applications/window-managers/wayfire/windecor.nix b/pkgs/applications/window-managers/wayfire/windecor.nix
deleted file mode 100644
index efe72b855df0..000000000000
--- a/pkgs/applications/window-managers/wayfire/windecor.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  wayfire,
-  eudev,
-  libinput,
-  libxkbcommon,
-  librsvg,
-  libGL,
-  xcbutilwm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "windecor";
-  version = "0.8.0";
-
-  src = fetchFromGitLab {
-    owner = "wayfireplugins";
-    repo = "windecor";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-v0kGT+KrtfFJ/hp1Dr8izKVj6UHhuW6udHFjWt1y9TY=";
-  };
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace "wayfire.get_variable( pkgconfig: 'metadatadir' )" "join_paths(get_option('prefix'), 'share/wayfire/metadata')"
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    wayfire
-    eudev
-    libinput
-    libxkbcommon
-    librsvg
-    libGL
-    xcbutilwm
-  ];
-
-  mesonFlags = [ "--sysconfdir=/etc" ];
-
-  meta = {
-    homepage = "https://gitlab.com/wayfireplugins/windecor";
-    description = "Window decoration plugin for wayfire";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wineee ];
-    inherit (wayfire.meta) platforms;
-  };
-})
