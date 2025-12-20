From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] xfce4-alsa-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:00 +0000
Message-ID: <472595.patch.c206733e8d2b@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/c206733e8d2b9d9bec6329156f7b7e87b1f324cf
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-alsa-plugin/package.nix | 51 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  4 +-
 .../xfce4-alsa-plugin/default.nix             | 51 -------------------
 3 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-alsa-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-alsa-plugin/package.nix b/pkgs/by-name/xf/xfce4-alsa-plugin/package.nix
new file mode 100644
index 000000000000..ab02e517467e
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-alsa-plugin/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  vala,
+  pkg-config,
+  gettext,
+  ninja,
+  alsa-lib,
+  xfce4-panel,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-alsa-plugin";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "equeim";
+    repo = "xfce4-alsa-plugin";
+    tag = finalAttrs.version;
+    hash = "sha256-95uVHDyXji8dut7qfE5V/uBBt6DPYF/YfudHe7HJcE8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    vala
+    pkg-config
+    gettext
+    ninja
+  ];
+
+  buildInputs = [
+    alsa-lib
+    xfce4-panel
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/equeim/xfce4-alsa-plugin";
+    description = "Simple ALSA volume control for xfce4-panel";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ProxyVT ];
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index a232610d7bcb..049b4c7111e6 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -89,8 +89,6 @@ makeScopeWithSplicing' {
 
       #### PANEL PLUGINS
 
-      xfce4-alsa-plugin = callPackage ./panel-plugins/xfce4-alsa-plugin { };
-
       xfce4-battery-plugin = callPackage ./panel-plugins/xfce4-battery-plugin { };
 
       xfce4-clipman-plugin = callPackage ./panel-plugins/xfce4-clipman-plugin { };
@@ -170,4 +168,6 @@ makeScopeWithSplicing' {
   xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
   xfce4-panel = lib.warnOnInstantiate "‘xfce.xfce4-panel’ was moved to top-level. Please use ‘pkgs.xfce4-panel’ directly" pkgs.xfce4-panel; # Added on 2025-12-23
   xfconf = lib.warnOnInstantiate "‘xfce.xfconf’ was moved to top-level. Please use ‘pkgs.xfconf’ directly" pkgs.xfconf; # Added on 2025-12-23
+
+  xfce4-alsa-plugin = lib.warnOnInstantiate "‘xfce.xfce4-alsa-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-alsa-plugin’ directly" pkgs.xfce4-alsa-plugin; # Added on 2025-12-19
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
deleted file mode 100644
index ab02e517467e..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-alsa-plugin/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  vala,
-  pkg-config,
-  gettext,
-  ninja,
-  alsa-lib,
-  xfce4-panel,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-alsa-plugin";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "equeim";
-    repo = "xfce4-alsa-plugin";
-    tag = finalAttrs.version;
-    hash = "sha256-95uVHDyXji8dut7qfE5V/uBBt6DPYF/YfudHe7HJcE8=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    meson
-    vala
-    pkg-config
-    gettext
-    ninja
-  ];
-
-  buildInputs = [
-    alsa-lib
-    xfce4-panel
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/equeim/xfce4-alsa-plugin";
-    description = "Simple ALSA volume control for xfce4-panel";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ProxyVT ];
-    teams = [ lib.teams.xfce ];
-  };
-})
