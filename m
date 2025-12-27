From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] xfce.xfce4-volumed-pulse: move to top-level
Date: Sat, 27 Dec 2025 02:31:36 +0000
Message-ID: <474484.patch.7b8ee7f09473@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/7b8ee7f094732ec19c61ed1fbf9ea8beb3ada2eb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-volumed-pulse/package.nix        | 59 +++++++++++++++++++
 .../xfce4-volumed-pulse/default.nix           | 59 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 60 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-volumed-pulse/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix

diff --git a/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix b/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix
new file mode 100644
index 000000000000..1aab0a5605cd
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  libnotify,
+  libpulseaudio,
+  keybinder3,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-volumed-pulse";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-volumed-pulse";
+    tag = "xfce4-volumed-pulse-${finalAttrs.version}";
+    hash = "sha256-TdvqvlpNDs9i7IzegqGYTdvy2OVMdQUFvuENNmpkqAY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libnotify
+    libpulseaudio
+    keybinder3
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-volumed-pulse-"; };
+
+  meta = {
+    description = "Volume keys control daemon for Xfce using pulseaudio";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-volumed-pulse";
+    mainProgram = "xfce4-volumed-pulse";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix b/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix
deleted file mode 100644
index 1aab0a5605cd..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  gtk3,
-  libnotify,
-  libpulseaudio,
-  keybinder3,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-volumed-pulse";
-  version = "0.3.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-volumed-pulse";
-    tag = "xfce4-volumed-pulse-${finalAttrs.version}";
-    hash = "sha256-TdvqvlpNDs9i7IzegqGYTdvy2OVMdQUFvuENNmpkqAY=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libnotify
-    libpulseaudio
-    keybinder3
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-volumed-pulse-"; };
-
-  meta = {
-    description = "Volume keys control daemon for Xfce using pulseaudio";
-    homepage = "https://gitlab.xfce.org/apps/xfce4-volumed-pulse";
-    mainProgram = "xfce4-volumed-pulse";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 206d060003d0..8b51048b996c 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -22,8 +22,6 @@ makeScopeWithSplicing' {
 
       xfdashboard = callPackage ./applications/xfdashboard { };
 
-      xfce4-volumed-pulse = callPackage ./applications/xfce4-volumed-pulse { };
-
       #### ART
 
       xfce4-icon-theme = callPackage ./art/xfce4-icon-theme { };
@@ -83,6 +81,7 @@ makeScopeWithSplicing' {
   xfce4-screenshooter = lib.warnOnInstantiate "‘xfce.xfce4-screenshooter’ was moved to top-level. Please use ‘pkgs.xfce4-screenshooter’ directly" pkgs.xfce4-screenshooter; # Added on 2025-12-26
   xfce4-taskmanager = lib.warnOnInstantiate "‘xfce.xfce4-taskmanager’ was moved to top-level. Please use ‘pkgs.xfce4-taskmanager’ directly" pkgs.xfce4-taskmanager; # Added on 2025-12-26
   xfce4-terminal = lib.warnOnInstantiate "‘xfce.xfce4-terminal’ was moved to top-level. Please use ‘pkgs.xfce4-terminal’ directly" pkgs.xfce4-terminal; # Added on 2025-12-26
+  xfce4-volumed-pulse = lib.warnOnInstantiate "‘xfce.xfce4-volumed-pulse’ was moved to top-level. Please use ‘pkgs.xfce4-volumed-pulse’ directly" pkgs.xfce4-volumed-pulse; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
