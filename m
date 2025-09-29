From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] archive: move to by-name
Date: Mon, 29 Sep 2025 16:56:20 +0000
Message-ID: <447235.patch.2c20eb701598@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/2c20eb701598efc2455866167bd4b22c526fa765
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archive/package.nix           | 53 +++++++++++++++++++
 .../xfce/thunar-plugins/archive/default.nix   | 53 -------------------
 2 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/ar/archive/package.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/archive/default.nix

diff --git a/pkgs/by-name/ar/archive/package.nix b/pkgs/by-name/ar/archive/package.nix
new file mode 100644
index 000000000000..0a544de1728c
--- /dev/null
+++ b/pkgs/by-name/ar/archive/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  thunar,
+  libxfce4util,
+  gettext,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thunar-archive-plugin";
+  version = "0.6.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "thunar-plugins";
+    repo = "thunar-archive-plugin";
+    tag = "thunar-archive-plugin-${finalAttrs.version}";
+    hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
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
+    thunar
+    glib
+    gtk3
+    libxfce4util
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "thunar-archive-plugin-"; };
+
+  meta = {
+    description = "Thunar plugin providing file context menus for archives";
+    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin";
+    license = lib.licenses.lgpl2Only;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
deleted file mode 100644
index 0a544de1728c..000000000000
--- a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3,
-  thunar,
-  libxfce4util,
-  gettext,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thunar-archive-plugin";
-  version = "0.6.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "thunar-plugins";
-    repo = "thunar-archive-plugin";
-    tag = "thunar-archive-plugin-${finalAttrs.version}";
-    hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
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
-    thunar
-    glib
-    gtk3
-    libxfce4util
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "thunar-archive-plugin-"; };
-
-  meta = {
-    description = "Thunar plugin providing file context menus for archives";
-    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin";
-    license = lib.licenses.lgpl2Only;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
