From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] xfce.thunar-volman: Move away from mkXfceDerivation
Date: Sun, 21 Dec 2025 14:51:31 +0000
Message-ID: <472972.patch.ecad8695e85d@nixpkgs.nixlore.dev>
In-Reply-To: <472972@nixpkgs.nixlore.dev>
References: <472972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472972/commits/ecad8695e85d7f3b97f1b92ac369bd61941e0cec
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 .../xfce/core/thunar-volman/default.nix       | 40 ++++++++++++++++---
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/core/thunar-volman/default.nix b/pkgs/desktops/xfce/core/thunar-volman/default.nix
index 42eeaba2aec1..777f845b3de1 100644
--- a/pkgs/desktops/xfce/core/thunar-volman/default.nix
+++ b/pkgs/desktops/xfce/core/thunar-volman/default.nix
@@ -1,19 +1,39 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
   exo,
   gtk3,
   libgudev,
   libxfce4ui,
   libxfce4util,
   xfconf,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "thunar-volman";
   version = "4.20.0";
 
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "thunar-volman";
+    tag = "thunar-volman-${finalAttrs.version}";
+    hash = "sha256-XIVs/vRwy3QJQW/U7eLBvGdzplWlhdxn3f1lyTQsmpE=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ];
+
   buildInputs = [
     exo
     gtk3
@@ -23,12 +43,20 @@ mkXfceDerivation {
     xfconf
   ];
 
-  sha256 = "sha256-XIVs/vRwy3QJQW/U7eLBvGdzplWlhdxn3f1lyTQsmpE=";
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
 
-  odd-unstable = false;
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "thunar-volman-";
+    odd-unstable = true;
+  };
 
   meta = {
     description = "Thunar extension for automatic management of removable drives and media";
+    homepage = "https://gitlab.xfce.org/xfce/thunar-volman";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "thunar-volman";
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
