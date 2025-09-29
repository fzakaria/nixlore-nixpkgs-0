From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] xfce4-pulseaudio-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:58 +0000
Message-ID: <447235.patch.bf19b2bb0a01@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/bf19b2bb0a01c29e5b5662f82775dded52cb678e
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-pulseaudio-plugin/package.nix    | 68 +++++++++++++++++++
 .../xfce4-pulseaudio-plugin/default.nix       | 68 -------------------
 2 files changed, 68 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix b/pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix
new file mode 100644
index 000000000000..46aa33786756
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-pulseaudio-plugin/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  exo,
+  gtk3,
+  libcanberra,
+  libpulseaudio,
+  libnotify,
+  libxfce4ui,
+  libxfce4util,
+  libxfce4windowing,
+  meson,
+  ninja,
+  pkg-config,
+  xfce4-panel,
+  xfconf,
+  keybinder3,
+  glib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-pulseaudio-plugin";
+  version = "0.5.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-pulseaudio-plugin";
+    tag = "xfce4-pulseaudio-plugin-${finalAttrs.version}";
+    hash = "sha256-068+lp1X2W201zWN15dklsfEy4Hdy3aOEqC/ic5fMNs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    exo
+    glib
+    gtk3
+    keybinder3
+    libcanberra
+    libnotify
+    libpulseaudio
+    libxfce4ui
+    libxfce4util
+    libxfce4windowing
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-pulseaudio-plugin-"; };
+
+  meta = {
+    description = "Adjust the audio volume of the PulseAudio sound system";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-pulseaudio-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
deleted file mode 100644
index 46aa33786756..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-pulseaudio-plugin/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  exo,
-  gtk3,
-  libcanberra,
-  libpulseaudio,
-  libnotify,
-  libxfce4ui,
-  libxfce4util,
-  libxfce4windowing,
-  meson,
-  ninja,
-  pkg-config,
-  xfce4-panel,
-  xfconf,
-  keybinder3,
-  glib,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-pulseaudio-plugin";
-  version = "0.5.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-pulseaudio-plugin";
-    tag = "xfce4-pulseaudio-plugin-${finalAttrs.version}";
-    hash = "sha256-068+lp1X2W201zWN15dklsfEy4Hdy3aOEqC/ic5fMNs=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    exo
-    glib
-    gtk3
-    keybinder3
-    libcanberra
-    libnotify
-    libpulseaudio
-    libxfce4ui
-    libxfce4util
-    libxfce4windowing
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-pulseaudio-plugin-"; };
-
-  meta = {
-    description = "Adjust the audio volume of the PulseAudio sound system";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-pulseaudio-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
