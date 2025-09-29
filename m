From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] xfce4-clipman-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:56 +0000
Message-ID: <447235.patch.f19ae77739c9@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/f19ae77739c917468091841a9e21b872ab22e5d7
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-clipman-plugin/package.nix       | 75 +++++++++++++++++++
 .../xfce4-clipman-plugin/default.nix          | 75 -------------------
 2 files changed, 75 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
new file mode 100644
index 000000000000..91228bf7e6ba
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libX11,
+  libXtst,
+  libxfce4ui,
+  libxfce4util,
+  qrencode,
+  xfce4-panel,
+  xfconf,
+  wayland,
+  wlr-protocols,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-clipman-plugin";
+  version = "1.7.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-clipman-plugin";
+    tag = "xfce4-clipman-plugin-${finalAttrs.version}";
+    hash = "sha256-w9axHJJnTQrkN9s3RQyvkOcK0FOqsvWpoJ+UCDntnZk=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libX11
+    libXtst
+    libxfce4ui
+    libxfce4util
+    qrencode
+    xfce4-panel
+    xfconf
+    wayland
+    wlr-protocols
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-clipman-plugin-"; };
+
+  meta = {
+    description = "Clipboard manager for Xfce panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-clipman-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
deleted file mode 100644
index 91228bf7e6ba..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-clipman-plugin/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libX11,
-  libXtst,
-  libxfce4ui,
-  libxfce4util,
-  qrencode,
-  xfce4-panel,
-  xfconf,
-  wayland,
-  wlr-protocols,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-clipman-plugin";
-  version = "1.7.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-clipman-plugin";
-    tag = "xfce4-clipman-plugin-${finalAttrs.version}";
-    hash = "sha256-w9axHJJnTQrkN9s3RQyvkOcK0FOqsvWpoJ+UCDntnZk=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libX11
-    libXtst
-    libxfce4ui
-    libxfce4util
-    qrencode
-    xfce4-panel
-    xfconf
-    wayland
-    wlr-protocols
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-clipman-plugin-"; };
-
-  meta = {
-    description = "Clipboard manager for Xfce panel";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-clipman-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
