From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-screenshot: remove :(
Date: Wed, 24 Dec 2025 12:16:17 +0000
Message-ID: <473840.patch.22d140995992@nixpkgs.nixlore.dev>
In-Reply-To: <473840@nixpkgs.nixlore.dev>
References: <473840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473840/commits/22d14099599293c4c6f184ca4689e88af602597c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/gnome-screenshot/-/commit/c04ddd5e1944f72c1c722b87e812475ba8fbdf2a
---
 pkgs/by-name/gn/gnome-screenshot/package.nix | 84 --------------------
 pkgs/by-name/yu/yubioath-flutter/package.nix |  1 -
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnome-screenshot/package.nix

diff --git a/pkgs/by-name/gn/gnome-screenshot/package.nix b/pkgs/by-name/gn/gnome-screenshot/package.nix
deleted file mode 100644
index ad8c4fb3f46c..000000000000
--- a/pkgs/by-name/gn/gnome-screenshot/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  stdenv,
-  lib,
-  gettext,
-  libxml2,
-  libhandy,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  libcanberra-gtk3,
-  gtk3,
-  glib,
-  meson,
-  ninja,
-  python3,
-  wrapGAppsHook3,
-  appstream-glib,
-  desktop-file-utils,
-  gnome,
-  adwaita-icon-theme,
-  gsettings-desktop-schemas,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-screenshot";
-  version = "41.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-screenshot/${lib.versions.major finalAttrs.version}/gnome-screenshot-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Stt97JJkKPdCY9V5ZnPPFC5HILbnaPVGio0JM/mMlZc=";
-  };
-
-  patches = [
-    # Fix build with meson 0.61
-    # https://gitlab.gnome.org/GNOME/gnome-screenshot/-/issues/186
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-screenshot/-/commit/b60dad3c2536c17bd201f74ad8e40eb74385ed9f.patch";
-      hash = "sha256-Js83h/3xxcw2hsgjzGa5lAYFXVrt6MPhXOTh5dZTx/w=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    appstream-glib
-    libxml2
-    desktop-file-utils
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-    libcanberra-gtk3
-    libhandy
-    adwaita-icon-theme
-    gsettings-desktop-schemas
-  ];
-
-  doCheck = true;
-
-  postPatch = ''
-    chmod +x build-aux/postinstall.py # patchShebangs requires executable file
-    patchShebangs build-aux/postinstall.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-screenshot";
-    };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-screenshot";
-    description = "Utility used in the GNOME desktop environment for taking screenshots";
-    mainProgram = "gnome-screenshot";
-    teams = [ lib.teams.gnome ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index dcc49c926388..297da6e87fcd 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -6,7 +6,6 @@
   pcre2,
   libnotify,
   libappindicator,
-  gnome-screenshot,
   removeReferencesTo,
   runCommand,
   yq-go,
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ecad3581d5e..b95f247b6d8b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1163,6 +1163,7 @@ mapAliases {
   gnome-pomodoro = focustimer; # Added 2026-05-24
   gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
   gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
+  gnome-screenshot = throw "'gnome-screenshot' has been removed in favor of native screenshot support of gnome-shell; Cinnamon users should use `cinnamon-screenshot` tool."; # Added 2025-12-24
   gnome-settings-daemon46 = throw "'gnome-settings-daemon46' has been removed, no longer used by Pantheon"; # Added 2026-01-24
   gns3Packages = throw "'gns3Packages' has been removed. Use 'gns3-gui' and 'gns3-server' instead."; # Added 2026-01-18
   gnu-cobol = throw "'gnu-cobol' has been renamed to/replaced by 'gnucobol'"; # Converted to throw 2025-10-27
