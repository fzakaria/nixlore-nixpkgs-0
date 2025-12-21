From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xfce.xfce4-panel: Move away from mkXfceDerivation
Date: Sun, 21 Dec 2025 14:51:35 +0000
Message-ID: <472972.patch.32abe8d23f01@nixpkgs.nixlore.dev>
In-Reply-To: <472972@nixpkgs.nixlore.dev>
References: <472972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472972/commits/32abe8d23f0164e56c2f06c862c6e280968e96dc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 .../xfce/core/xfce4-panel/default.nix         | 41 ++++++++++++++++---
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index d7873ab66722..fe8cfc0a1b33 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -1,8 +1,12 @@
 {
   stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
   python3,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
   cairo,
   exo,
   garcon,
@@ -22,17 +26,32 @@
   buildPackages,
   gobject-introspection,
   vala,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-panel";
   version = "4.20.5";
 
-  sha256 = "sha256-Jftj+EmmsKfK9jk8rj5uMjpteFUHFgOpoEol8JReDNI=";
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-panel";
+    tag = "xfce4-panel-${finalAttrs.version}";
+    hash = "sha256-Jftj+EmmsKfK9jk8rj5uMjpteFUHFgOpoEol8JReDNI=";
+  };
 
   nativeBuildInputs = [
+    gettext
+    pkg-config
     python3
+    xfce4-dev-tools
+    wrapGAppsHook3
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
@@ -65,8 +84,20 @@ mkXfceDerivation {
        --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
   '';
 
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-panel-";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Panel for the Xfce desktop environment";
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-panel";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-panel";
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
