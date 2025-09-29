From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] xfce4-alsa-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:59 +0000
Message-ID: <447235.patch.23478d640791@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/23478d640791b73bad7a7521fc6174caffed69f5
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-alsa-plugin/package.nix | 51 +++++++++++++++++++
 .../xfce4-alsa-plugin/default.nix             | 51 -------------------
 2 files changed, 51 insertions(+), 51 deletions(-)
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
