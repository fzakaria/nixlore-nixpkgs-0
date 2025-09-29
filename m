From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] xfce4-windowck-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:57 +0000
Message-ID: <447235.patch.6b4bf7c09d3b@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/6b4bf7c09d3b5b233ee2764a49823e781faa856d
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-windowck-plugin/package.nix      | 62 +++++++++++++++++++
 .../xfce4-windowck-plugin/default.nix         | 62 -------------------
 2 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-windowck-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix b/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix
new file mode 100644
index 000000000000..638db060387b
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-windowck-plugin/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  glib,
+  gtk3,
+  libwnck,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-windowck-plugin";
+  version = "0.6.1";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-windowck-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-windowck-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Ay4wXXTxe9ZbKL0mDPGS/PiqDfM9EWCH5IX9E2i3zzk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libwnck
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-windowck-plugin";
+    rev-prefix = "xfce4-windowck-plugin-";
+  };
+
+  meta = {
+    description = "Xfce panel plugin for displaying window title and buttons";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-windowck-plugin";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
deleted file mode 100644
index 638db060387b..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  glib,
-  gtk3,
-  libwnck,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-windowck-plugin";
-  version = "0.6.1";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-windowck-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-windowck-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Ay4wXXTxe9ZbKL0mDPGS/PiqDfM9EWCH5IX9E2i3zzk=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libwnck
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-windowck-plugin";
-    rev-prefix = "xfce4-windowck-plugin-";
-  };
-
-  meta = {
-    description = "Xfce panel plugin for displaying window title and buttons";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-windowck-plugin";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
