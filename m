From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] xfce.parole: move to top-level
Date: Sat, 27 Dec 2025 02:31:26 +0000
Message-ID: <474484.patch.bb0961194e5b@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/bb0961194e5b0075640832362242a4928c818f9e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parole/package.nix            | 73 +++++++++++++++++++
 .../xfce/applications/parole/default.nix      | 73 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 74 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/pa/parole/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/parole/default.nix

diff --git a/pkgs/by-name/pa/parole/package.nix b/pkgs/by-name/pa/parole/package.nix
new file mode 100644
index 000000000000..f3a5c0de09ae
--- /dev/null
+++ b/pkgs/by-name/pa/parole/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  dbus,
+  dbus-glib,
+  gst_all_1,
+  glib,
+  gtk3,
+  libnotify,
+  libX11,
+  libxfce4ui,
+  libxfce4util,
+  taglib,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "parole";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "parole";
+    tag = "parole-${finalAttrs.version}";
+    hash = "sha256-I1wZsuZ/NM5bH6QTJpwd5WL9cIGNtkAxA2j5vhhdaTE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    dbus-glib # dbus-binding-tool
+    glib # glib-genmarshal
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus
+    dbus-glib
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    glib
+    gtk3
+    libnotify
+    libX11
+    libxfce4ui
+    libxfce4util
+    taglib
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "parole-"; };
+
+  meta = {
+    description = "Modern simple media player";
+    homepage = "https://gitlab.xfce.org/apps/parole";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "parole";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/parole/default.nix b/pkgs/desktops/xfce/applications/parole/default.nix
deleted file mode 100644
index f3a5c0de09ae..000000000000
--- a/pkgs/desktops/xfce/applications/parole/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  dbus,
-  dbus-glib,
-  gst_all_1,
-  glib,
-  gtk3,
-  libnotify,
-  libX11,
-  libxfce4ui,
-  libxfce4util,
-  taglib,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "parole";
-  version = "4.20.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "parole";
-    tag = "parole-${finalAttrs.version}";
-    hash = "sha256-I1wZsuZ/NM5bH6QTJpwd5WL9cIGNtkAxA2j5vhhdaTE=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    dbus-glib # dbus-binding-tool
-    glib # glib-genmarshal
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dbus
-    dbus-glib
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    glib
-    gtk3
-    libnotify
-    libX11
-    libxfce4ui
-    libxfce4util
-    taglib
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "parole-"; };
-
-  meta = {
-    description = "Modern simple media player";
-    homepage = "https://gitlab.xfce.org/apps/parole";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "parole";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 81f1b239a112..a69a70ded024 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### APPLICATIONS
 
-      parole = callPackage ./applications/parole { };
-
       ristretto = callPackage ./applications/ristretto { };
 
       xfmpc = callPackage ./applications/xfmpc { };
@@ -93,6 +91,7 @@ makeScopeWithSplicing' {
   gigolo = lib.warnOnInstantiate "‘xfce.gigolo’ was moved to top-level. Please use ‘pkgs.gigolo’ directly" pkgs.gigolo; # Added on 2025-12-26
   mousepad = lib.warnOnInstantiate "‘xfce.mousepad’ was moved to top-level. Please use ‘pkgs.mousepad’ directly" pkgs.mousepad; # Added on 2025-12-26
   orage = lib.warnOnInstantiate "‘xfce.orage’ was moved to top-level. Please use ‘pkgs.orage’ directly" pkgs.orage; # Added on 2025-12-26
+  parole = lib.warnOnInstantiate "‘xfce.parole’ was moved to top-level. Please use ‘pkgs.parole’ directly" pkgs.parole; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
