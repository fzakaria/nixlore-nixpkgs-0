From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] xfce4-mailwatch-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:00 +0000
Message-ID: <447235.patch.92a0bc4dfc22@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/92a0bc4dfc2243c86fb651ee769310ae82c40e1d
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-mailwatch-plugin/package.nix     | 61 +++++++++++++++++++
 .../xfce4-mailwatch-plugin/default.nix        | 61 -------------------
 2 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
new file mode 100644
index 000000000000..aba48cca097a
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  xfce4-panel,
+  libxfce4ui,
+  libxfce4util,
+  exo,
+  glib,
+  gtk3,
+  gnutls,
+  libgcrypt,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-mailwatch-plugin";
+  version = "1.4.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-mailwatch-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mailwatch-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-XCEQJdsQlmY/prjMQSE0ZKbXHyTnYyZJnYV/+B6jhh8=";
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
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    exo
+    glib
+    gtk3
+    gnutls
+    libgcrypt
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
+    rev-prefix = "xfce4-mailwatch-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
+    description = "Mail watcher plugin for Xfce panel";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
deleted file mode 100644
index aba48cca097a..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  xfce4-panel,
-  libxfce4ui,
-  libxfce4util,
-  exo,
-  glib,
-  gtk3,
-  gnutls,
-  libgcrypt,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-mailwatch-plugin";
-  version = "1.4.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-mailwatch-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mailwatch-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XCEQJdsQlmY/prjMQSE0ZKbXHyTnYyZJnYV/+B6jhh8=";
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
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    exo
-    glib
-    gtk3
-    gnutls
-    libgcrypt
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
-    rev-prefix = "xfce4-mailwatch-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-mailwatch-plugin";
-    description = "Mail watcher plugin for Xfce panel";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
