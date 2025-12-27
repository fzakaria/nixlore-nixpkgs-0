From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] xfce.mousepad: move to top-level
Date: Sat, 27 Dec 2025 02:31:24 +0000
Message-ID: <474484.patch.5c68b66f0ecb@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/5c68b66f0ecb5c8d93588bf16cfe56d4a8870359
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mousepad/package.nix          | 67 +++++++++++++++++++
 .../xfce/applications/mousepad/default.nix    | 67 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 68 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/mo/mousepad/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/mousepad/default.nix

diff --git a/pkgs/by-name/mo/mousepad/package.nix b/pkgs/by-name/mo/mousepad/package.nix
new file mode 100644
index 000000000000..f9e7c5f6edb9
--- /dev/null
+++ b/pkgs/by-name/mo/mousepad/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  glib,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  gspell,
+  gtk3,
+  gtksourceview4,
+  libxfce4ui,
+  xfconf,
+  enablePolkit ? true,
+  polkit,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mousepad";
+  version = "0.6.5";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "mousepad";
+    tag = "mousepad-${finalAttrs.version}";
+    hash = "sha256-5ywpQY4KUnjFCLSAXQo3huzZf94YHK9SLmkkNtfx4Ho=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-schemas
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gspell
+    gtk3
+    gtksourceview4
+    libxfce4ui # for shortcut plugin
+    xfconf # required by libxfce4kbd-private-3
+  ]
+  ++ lib.optionals enablePolkit [
+    polkit
+  ];
+
+  # Use the GSettings keyfile backend rather than the default
+  mesonFlags = [ "-Dkeyfile-settings=true" ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "mousepad-"; };
+
+  meta = {
+    description = "Simple text editor for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/mousepad";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "mousepad";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/mousepad/default.nix b/pkgs/desktops/xfce/applications/mousepad/default.nix
deleted file mode 100644
index f9e7c5f6edb9..000000000000
--- a/pkgs/desktops/xfce/applications/mousepad/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  glib,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  gspell,
-  gtk3,
-  gtksourceview4,
-  libxfce4ui,
-  xfconf,
-  enablePolkit ? true,
-  polkit,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mousepad";
-  version = "0.6.5";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "mousepad";
-    tag = "mousepad-${finalAttrs.version}";
-    hash = "sha256-5ywpQY4KUnjFCLSAXQo3huzZf94YHK9SLmkkNtfx4Ho=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    glib # glib-compile-schemas
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gspell
-    gtk3
-    gtksourceview4
-    libxfce4ui # for shortcut plugin
-    xfconf # required by libxfce4kbd-private-3
-  ]
-  ++ lib.optionals enablePolkit [
-    polkit
-  ];
-
-  # Use the GSettings keyfile backend rather than the default
-  mesonFlags = [ "-Dkeyfile-settings=true" ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "mousepad-"; };
-
-  meta = {
-    description = "Simple text editor for Xfce";
-    homepage = "https://gitlab.xfce.org/apps/mousepad";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "mousepad";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index cc29da55ce1b..5db890fe4cd9 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### APPLICATIONS
 
-      mousepad = callPackage ./applications/mousepad { };
-
       orage = callPackage ./applications/orage { };
 
       parole = callPackage ./applications/parole { };
@@ -95,6 +93,7 @@ makeScopeWithSplicing' {
   xfce4-appfinder = lib.warnOnInstantiate "‘xfce.xfce4-appfinder’ was moved to top-level. Please use ‘pkgs.xfce4-appfinder’ directly" pkgs.xfce4-appfinder; # Added on 2025-12-26
   catfish = lib.warnOnInstantiate "‘xfce.catfish’ was moved to top-level. Please use ‘pkgs.catfish’ directly" pkgs.catfish; # Added on 2025-12-26
   gigolo = lib.warnOnInstantiate "‘xfce.gigolo’ was moved to top-level. Please use ‘pkgs.gigolo’ directly" pkgs.gigolo; # Added on 2025-12-26
+  mousepad = lib.warnOnInstantiate "‘xfce.mousepad’ was moved to top-level. Please use ‘pkgs.mousepad’ directly" pkgs.mousepad; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
