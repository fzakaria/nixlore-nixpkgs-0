From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] xfce4-xkb-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:08 +0000
Message-ID: <447235.patch.088eb2ff0eec@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/088eb2ff0eec9f1f9f06c609000abe065c7bad9f
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-xkb-plugin/package.nix  | 67 +++++++++++++++++++
 .../xfce4-xkb-plugin/default.nix              | 67 -------------------
 2 files changed, 67 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix b/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
new file mode 100644
index 000000000000..e10dc5a10631
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  libnotify,
+  librsvg,
+  libwnck,
+  libxklavier,
+  garcon,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-xkb-plugin";
+  version = "0.9.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-xkb-plugin";
+    tag = "xfce4-xkb-plugin-${finalAttrs.version}";
+    hash = "sha256-yLlUKp7X8bylJs7ioQJ36mfqFlsiZXOgFXa0ZP7AG1E=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    garcon
+    glib
+    gtk3
+    libnotify
+    librsvg
+    libxfce4ui
+    libxfce4util
+    libxklavier
+    libwnck
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-xkb-plugin-"; };
+
+  meta = {
+    description = "Allows you to setup and use multiple keyboard layouts";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-xkb-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix
deleted file mode 100644
index e10dc5a10631..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3,
-  libnotify,
-  librsvg,
-  libwnck,
-  libxklavier,
-  garcon,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-xkb-plugin";
-  version = "0.9.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-xkb-plugin";
-    tag = "xfce4-xkb-plugin-${finalAttrs.version}";
-    hash = "sha256-yLlUKp7X8bylJs7ioQJ36mfqFlsiZXOgFXa0ZP7AG1E=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    garcon
-    glib
-    gtk3
-    libnotify
-    librsvg
-    libxfce4ui
-    libxfce4util
-    libxklavier
-    libwnck
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-xkb-plugin-"; };
-
-  meta = {
-    description = "Allows you to setup and use multiple keyboard layouts";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-xkb-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
