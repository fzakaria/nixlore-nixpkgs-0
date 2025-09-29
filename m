From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] xfce4-i3-workspaces-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:09 +0000
Message-ID: <447235.patch.4bc706b41642@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/4bc706b41642147f058a954f4732583ae2e248a2
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-i3-workspaces-plugin/package.nix | 59 +++++++++++++++++++
 .../xfce4-i3-workspaces-plugin/default.nix    | 59 -------------------
 2 files changed, 59 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
new file mode 100644
index 000000000000..048f75f87d0a
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gettext,
+  pkg-config,
+  intltool,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-dev-tools,
+  xfce4-panel,
+  i3ipc-glib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfce4-i3-workspaces-plugin";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "denesb";
+    repo = "xfce4-i3-workspaces-plugin";
+    rev = version;
+    sha256 = "sha256-CKpofupoJhe5IORJgij6gOGotB+dGkUDtTUdon8/JdE=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    intltool
+    xfce4-dev-tools
+  ];
+
+  buildInputs = [
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    i3ipc-glib
+  ];
+
+  patches = [
+    # Fix build with gettext 0.25
+    # https://hydra.nixos.org/build/302762031/nixlog/2
+    # FIXME: remove when gettext is fixed
+    ./gettext-0.25.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/denesb/xfce4-i3-workspaces-plugin";
+    description = "Workspace switcher plugin for xfce4-panel which can be used for the i3 window manager";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ berbiche ];
+    teams = [ teams.xfce ];
+  };
+}
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
deleted file mode 100644
index 048f75f87d0a..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gettext,
-  pkg-config,
-  intltool,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-dev-tools,
-  xfce4-panel,
-  i3ipc-glib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xfce4-i3-workspaces-plugin";
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "denesb";
-    repo = "xfce4-i3-workspaces-plugin";
-    rev = version;
-    sha256 = "sha256-CKpofupoJhe5IORJgij6gOGotB+dGkUDtTUdon8/JdE=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    intltool
-    xfce4-dev-tools
-  ];
-
-  buildInputs = [
-    gtk3
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    i3ipc-glib
-  ];
-
-  patches = [
-    # Fix build with gettext 0.25
-    # https://hydra.nixos.org/build/302762031/nixlog/2
-    # FIXME: remove when gettext is fixed
-    ./gettext-0.25.patch
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/denesb/xfce4-i3-workspaces-plugin";
-    description = "Workspace switcher plugin for xfce4-panel which can be used for the i3 window manager";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ berbiche ];
-    teams = [ teams.xfce ];
-  };
-}
