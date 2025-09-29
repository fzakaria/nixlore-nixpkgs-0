From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] xfce4-mpc-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:12 +0000
Message-ID: <447235.patch.ab2b358caf8f@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/ab2b358caf8fd42d5505f268ceb4d6772ce640dc
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-mpc-plugin/package.nix  | 57 +++++++++++++++++++
 .../xfce4-mpc-plugin/default.nix              | 57 -------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-mpc-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix b/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix
new file mode 100644
index 000000000000..38ef33ee1a0a
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  libmpd,
+  libxfce4util,
+  xfce4-panel,
+  libxfce4ui,
+  glib,
+  gtk3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-mpc-plugin";
+  version = "0.6.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-mpc-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mpc-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-3uW8wFZrotyVucO0yt1eizuyeYpUoqjYZScIkV/kXVA=";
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
+    libmpd
+    libxfce4util
+    libxfce4ui
+    xfce4-panel
+    glib
+    gtk3
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-mpc-plugin";
+    rev-prefix = "xfce4-mpc-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-mpc-plugin";
+    description = "MPD plugin for Xfce panel";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd0;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
deleted file mode 100644
index 38ef33ee1a0a..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  libmpd,
-  libxfce4util,
-  xfce4-panel,
-  libxfce4ui,
-  glib,
-  gtk3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-mpc-plugin";
-  version = "0.6.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-mpc-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mpc-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3uW8wFZrotyVucO0yt1eizuyeYpUoqjYZScIkV/kXVA=";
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
-    libmpd
-    libxfce4util
-    libxfce4ui
-    xfce4-panel
-    glib
-    gtk3
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-mpc-plugin";
-    rev-prefix = "xfce4-mpc-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-mpc-plugin";
-    description = "MPD plugin for Xfce panel";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.bsd0;
-    teams = [ lib.teams.xfce ];
-  };
-})
