From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] xfce4-fsguard-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:05 +0000
Message-ID: <447235.patch.ff623bf6037b@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/ff623bf6037b95806515be0627b574ff7d2e66e1
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-fsguard-plugin/package.nix       | 55 +++++++++++++++++++
 .../xfce4-fsguard-plugin/default.nix          | 55 -------------------
 2 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-fsguard-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix b/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix
new file mode 100644
index 000000000000..86dd2246d3d4
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  libxfce4util,
+  xfce4-panel,
+  libxfce4ui,
+  glib,
+  gtk3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-fsguard-plugin";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-fsguard-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-fsguard-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-nkDPPOezThwn1rRC86BniGw1FUtdDE1kSiOQOGEdpk8=";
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
+    libxfce4util
+    libxfce4ui
+    xfce4-panel
+    glib
+    gtk3
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-fsguard-plugin";
+    rev-prefix = "xfce4-fsguard-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-fsguard-plugin";
+    description = "Filesystem usage monitor plugin for the Xfce panel";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-fsguard-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-fsguard-plugin/default.nix
deleted file mode 100644
index 86dd2246d3d4..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-fsguard-plugin/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  libxfce4util,
-  xfce4-panel,
-  libxfce4ui,
-  glib,
-  gtk3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-fsguard-plugin";
-  version = "1.2.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-fsguard-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-fsguard-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nkDPPOezThwn1rRC86BniGw1FUtdDE1kSiOQOGEdpk8=";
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
-    libxfce4util
-    libxfce4ui
-    xfce4-panel
-    glib
-    gtk3
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-fsguard-plugin";
-    rev-prefix = "xfce4-fsguard-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-fsguard-plugin";
-    description = "Filesystem usage monitor plugin for the Xfce panel";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
