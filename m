From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] xfce.xfce4-dict: move to top-level
Date: Sat, 27 Dec 2025 02:31:29 +0000
Message-ID: <474484.patch.f2d64522f668@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/f2d64522f66881b6c39f2faea0b64cc167a1529c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-dict/package.nix        | 57 +++++++++++++++++++
 .../xfce/applications/xfce4-dict/default.nix  | 57 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 58 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-dict/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-dict/default.nix

diff --git a/pkgs/by-name/xf/xfce4-dict/package.nix b/pkgs/by-name/xf/xfce4-dict/package.nix
new file mode 100644
index 000000000000..e5adef9a0bb3
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-dict/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-dict";
+  version = "0.8.9";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-dict";
+    tag = "xfce4-dict-${finalAttrs.version}";
+    hash = "sha256-cl5TnPlgGUZ4esdkptyXO+LagdAboSzR4m0cCre9RHA=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-dict-"; };
+
+  meta = {
+    description = "Dictionary Client for the Xfce desktop environment";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-dict";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-dict";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-dict/default.nix b/pkgs/desktops/xfce/applications/xfce4-dict/default.nix
deleted file mode 100644
index e5adef9a0bb3..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-dict/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-dict";
-  version = "0.8.9";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-dict";
-    tag = "xfce4-dict-${finalAttrs.version}";
-    hash = "sha256-cl5TnPlgGUZ4esdkptyXO+LagdAboSzR4m0cCre9RHA=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-dict-"; };
-
-  meta = {
-    description = "Dictionary Client for the Xfce desktop environment";
-    homepage = "https://gitlab.xfce.org/apps/xfce4-dict";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-dict";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index ce0e34f8c214..f49632f37d30 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -22,8 +22,6 @@ makeScopeWithSplicing' {
 
       xfce4-taskmanager = callPackage ./applications/xfce4-taskmanager { };
 
-      xfce4-dict = callPackage ./applications/xfce4-dict { };
-
       xfce4-terminal = callPackage ./applications/xfce4-terminal { };
 
       xfce4-screensaver = callPackage ./applications/xfce4-screensaver { };
@@ -90,6 +88,7 @@ makeScopeWithSplicing' {
   parole = lib.warnOnInstantiate "‘xfce.parole’ was moved to top-level. Please use ‘pkgs.parole’ directly" pkgs.parole; # Added on 2025-12-26
   ristretto = lib.warnOnInstantiate "‘xfce.ristretto’ was moved to top-level. Please use ‘pkgs.ristretto’ directly" pkgs.ristretto; # Added on 2025-12-26
   xfburn = lib.warnOnInstantiate "‘xfce.xfburn’ was moved to top-level. Please use ‘pkgs.xfburn’ directly" pkgs.xfburn; # Added on 2025-12-26
+  xfce4-dict = lib.warnOnInstantiate "‘xfce.xfce4-dict’ was moved to top-level. Please use ‘pkgs.xfce4-dict’ directly" pkgs.xfce4-dict; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
