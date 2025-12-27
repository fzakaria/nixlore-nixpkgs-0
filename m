From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/40] xfce.gigolo: move to top-level
Date: Sat, 27 Dec 2025 02:31:23 +0000
Message-ID: <474484.patch.48ee6728651a@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/48ee6728651aaec0290e327661a6a2c3b4af615e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gigolo/package.nix            | 51 +++++++++++++++++++
 .../xfce/applications/gigolo/default.nix      | 51 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 52 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/gi/gigolo/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/gigolo/default.nix

diff --git a/pkgs/by-name/gi/gigolo/package.nix b/pkgs/by-name/gi/gigolo/package.nix
new file mode 100644
index 000000000000..18ea497cbfb7
--- /dev/null
+++ b/pkgs/by-name/gi/gigolo/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  glib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gigolo";
+  version = "0.6.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "gigolo";
+    tag = "gigolo-${finalAttrs.version}";
+    hash = "sha256-tyFjVvtDE25y6rnmlESdl8s/GdyHGqbn2Dn/ymIIgWs=";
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
+    gtk3
+    glib
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "gigolo-"; };
+
+  meta = {
+    description = "Frontend to easily manage connections to remote filesystems";
+    homepage = "https://gitlab.xfce.org/apps/gigolo";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "gigolo";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/gigolo/default.nix b/pkgs/desktops/xfce/applications/gigolo/default.nix
deleted file mode 100644
index 18ea497cbfb7..000000000000
--- a/pkgs/desktops/xfce/applications/gigolo/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  gtk3,
-  glib,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gigolo";
-  version = "0.6.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "gigolo";
-    tag = "gigolo-${finalAttrs.version}";
-    hash = "sha256-tyFjVvtDE25y6rnmlESdl8s/GdyHGqbn2Dn/ymIIgWs=";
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
-    gtk3
-    glib
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "gigolo-"; };
-
-  meta = {
-    description = "Frontend to easily manage connections to remote filesystems";
-    homepage = "https://gitlab.xfce.org/apps/gigolo";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "gigolo";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index cd9f94d1db51..cc29da55ce1b 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### APPLICATIONS
 
-      gigolo = callPackage ./applications/gigolo { };
-
       mousepad = callPackage ./applications/mousepad { };
 
       orage = callPackage ./applications/orage { };
@@ -96,6 +94,7 @@ makeScopeWithSplicing' {
   xfwm4 = lib.warnOnInstantiate "‘xfce.xfwm4’ was moved to top-level. Please use ‘pkgs.xfwm4’ directly" pkgs.xfwm4; # Added on 2025-12-26
   xfce4-appfinder = lib.warnOnInstantiate "‘xfce.xfce4-appfinder’ was moved to top-level. Please use ‘pkgs.xfce4-appfinder’ directly" pkgs.xfce4-appfinder; # Added on 2025-12-26
   catfish = lib.warnOnInstantiate "‘xfce.catfish’ was moved to top-level. Please use ‘pkgs.catfish’ directly" pkgs.catfish; # Added on 2025-12-26
+  gigolo = lib.warnOnInstantiate "‘xfce.gigolo’ was moved to top-level. Please use ‘pkgs.gigolo’ directly" pkgs.gigolo; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
