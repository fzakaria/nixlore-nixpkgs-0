From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] xfce.xfce4-power-manager: Move away from mkXfceDerivation
Date: Mon, 22 Dec 2025 15:54:27 +0000
Message-ID: <473345.patch.8f5143140753@nixpkgs.nixlore.dev>
In-Reply-To: <473345@nixpkgs.nixlore.dev>
References: <473345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473345/commits/8f5143140753be37e91eb2b90bba669726261244
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 .../xfce/core/xfce4-power-manager/default.nix | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix b/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix
index 3ab492ea7d01..b32bb82307cb 100644
--- a/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-power-manager/default.nix
@@ -1,7 +1,12 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
   wayland-scanner,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
   gtk3,
   libnotify,
   libxfce4ui,
@@ -12,17 +17,27 @@
   wlr-protocols,
   xfconf,
   xfce4-panel,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-power-manager";
   version = "4.20.0";
 
-  sha256 = "sha256-qKUdrr+giLzNemhT3EQsOKTSiIx50NakmK14Ak7ZOCE=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-power-manager";
+    tag = "xfce4-power-manager-${finalAttrs.version}";
+    hash = "sha256-qKUdrr+giLzNemhT3EQsOKTSiIx50NakmK14Ak7ZOCE=";
+  };
 
   nativeBuildInputs = [
+    gettext
+    pkg-config
     wayland-scanner
+    xfce4-dev-tools
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -46,8 +61,20 @@ mkXfceDerivation {
     substituteInPlace src/xfpm-suspend.c --replace-fail "SBINDIR" "\"/run/current-system/sw/bin\""
   '';
 
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-power-manager-";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Power manager for the Xfce Desktop Environment";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-power-manager";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-power-manager";
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
