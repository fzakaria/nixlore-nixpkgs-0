From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] xfce.xfce4-settings: Move away from mkXfceDerivation
Date: Mon, 22 Dec 2025 15:54:29 +0000
Message-ID: <473345.patch.9384aa3e783c@nixpkgs.nixlore.dev>
In-Reply-To: <473345@nixpkgs.nixlore.dev>
References: <473345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473345/commits/9384aa3e783c987fdc2f67f29ce87edaf358c566
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 .../xfce/core/xfce4-settings/default.nix      | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
index c4df65645e02..2fc5f5dddd95 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
@@ -1,7 +1,12 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
   wayland-scanner,
+  wrapGAppsHook3,
   exo,
   garcon,
   gtk3,
@@ -23,17 +28,27 @@
   xf86inputlibinput,
   colord,
   withColord ? true,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-settings";
   version = "4.20.2";
 
-  sha256 = "sha256-hx1ilXPcwWWDwNR/k2b+9vR5aCv9UlPR0d42OE6JxEk=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-settings";
+    tag = "xfce4-settings-${finalAttrs.version}";
+    hash = "sha256-hx1ilXPcwWWDwNR/k2b+9vR5aCv9UlPR0d42OE6JxEk=";
+  };
 
   nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
     wayland-scanner
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -56,6 +71,7 @@ mkXfceDerivation {
   ++ lib.optionals withColord [ colord ];
 
   configureFlags = [
+    "--enable-maintainer-mode"
     "--enable-pluggable-dialogs"
     "--enable-sound-settings"
     (lib.enableFeature withXrandr "xrandr")
@@ -63,8 +79,19 @@ mkXfceDerivation {
   ++ lib.optionals withUpower [ "--enable-upower-glib" ]
   ++ lib.optionals withColord [ "--enable-colord" ];
 
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-settings-";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Settings manager for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-settings";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-settings-manager";
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
