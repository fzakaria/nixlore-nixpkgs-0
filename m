From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sequeler: drop
Date: Sun, 25 Oct 2026 16:14:13 +0000
Message-ID: <578874.patch.91c65f7db3fe@nixpkgs.nixlore.dev>
In-Reply-To: <578874@nixpkgs.nixlore.dev>
References: <578874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578874/commits/91c65f7db3fe4e45e7cb1ec68f356a527f8bd307
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package depends on libgda, which has been
effectively unmaintained upstream since December 2023 [1], which I find
problematic for a database client library.

[1] https://gitlab.gnome.org/GNOME/libgda/-/commits/master
---
 pkgs/by-name/se/sequeler/package.nix | 105 ---------------------------
 pkgs/top-level/aliases.nix           |   1 +
 2 files changed, 1 insertion(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/se/sequeler/package.nix

diff --git a/pkgs/by-name/se/sequeler/package.nix b/pkgs/by-name/se/sequeler/package.nix
deleted file mode 100644
index 7c5c9dd64612..000000000000
--- a/pkgs/by-name/se/sequeler/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  vala,
-  meson,
-  ninja,
-  pkg-config,
-  pantheon,
-  gettext,
-  wrapGAppsHook3,
-  desktop-file-utils,
-  gtk3,
-  glib,
-  libgee,
-  libgda5,
-  gtksourceview4,
-  libxml2,
-  libsecret,
-  libssh2,
-}:
-
-let
-  sqlGda = libgda5.override {
-    mysqlSupport = true;
-    postgresSupport = true;
-  };
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sequeler";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "ellie-commons";
-    repo = "sequeler";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-woZkQP28+SloWSkLhtlvkR3RpJE0iGT64cXAfM3JsEI=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-    gettext
-    wrapGAppsHook3
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-    pantheon.granite
-    pantheon.elementary-icon-theme
-    libgee
-    sqlGda
-    gtksourceview4
-    libxml2
-    libsecret
-    libssh2
-  ];
-
-  postPatch = ''
-    # Avoid flatpak-specific theme setting.
-    # https://github.com/ellie-commons/sequeler/pull/436#discussion_r2649202543
-    # https://github.com/elementary/flatpak-platform/blob/9.1.0/io.elementary.Sdk.json.in#L229
-    substituteInPlace src/Application.vala --replace-fail \
-      'gtk_settings.gtk_theme_name = "elementary"' \
-      'gtk_settings.gtk_theme_name = "io.elementary.stylesheet.blueberry"'
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # The GTK theme is hardcoded.
-      --prefix XDG_DATA_DIRS : "${pantheon.elementary-gtk-theme}/share"
-      # The icon theme is hardcoded.
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
-    )
-  '';
-
-  passthru = {
-    updateScript = gitUpdater {
-      # Upstream frequently tags these to fix flatpak builds, which are mostly irrelevant to us.
-      ignoredVersions = "-";
-      rev-prefix = "v";
-    };
-  };
-
-  meta = {
-    description = "Friendly SQL Client";
-    longDescription = ''
-      Sequeler is a native Linux SQL client built in Vala and Gtk. It allows you
-      to connect to your local and remote databases, write SQL in a handy text
-      editor with language recognition, and visualize SELECT results in a
-      Gtk.Grid Widget.
-    '';
-    homepage = "https://github.com/ellie-commons/sequeler";
-    license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.pantheon ];
-    platforms = lib.platforms.linux;
-    mainProgram = "io.github.ellie_commons.sequeler";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ee5de367cec..c1ecccdb7f0b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2501,6 +2501,7 @@ mapAliases {
   semantik = throw "'semantik' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
   seq24 = throw "'seq24' has been removed as it was unmaintained upsteam and depended on the deprecated GTK 2 engine."; # Added 2026-08-03
+  sequeler = throw "'sequeler' has been removed as it depended on the unmaintained libgda database client library"; # Added 2026-10-25
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
   sequoia-sqop = sequoia-sop; # Added 2026-01-23
   serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
