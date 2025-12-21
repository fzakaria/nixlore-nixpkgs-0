From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] xfce.libxfce4windowing: Move away from mkXfceDerivation
Date: Sun, 21 Dec 2025 14:51:28 +0000
Message-ID: <472972.patch.404177e8da44@nixpkgs.nixlore.dev>
In-Reply-To: <472972@nixpkgs.nixlore.dev>
References: <472972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472972/commits/404177e8da440f90a930eab17e2b5c6b4e24ade5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 .../xfce/core/libxfce4windowing/default.nix   | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
index 2b08e334a79d..8e82630e099f 100644
--- a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
@@ -1,9 +1,12 @@
 {
   stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
   python3,
   wayland-scanner,
+  xfce4-dev-tools,
   glib,
   gtk3,
   libdisplay-info,
@@ -18,18 +21,32 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   buildPackages,
   gobject-introspection,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "libxfce4windowing";
   version = "4.20.4";
 
-  sha256 = "sha256-8iLkljuGyJ4giVN5yuOFuTZsrdr8U3avTS/1aRSpaxc=";
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "libxfce4windowing";
+    tag = "libxfce4windowing-${finalAttrs.version}";
+    hash = "sha256-8iLkljuGyJ4giVN5yuOFuTZsrdr8U3avTS/1aRSpaxc=";
+  };
 
   nativeBuildInputs = [
+    gettext
+    pkg-config
     python3
     wayland-scanner
+    xfce4-dev-tools
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
@@ -51,9 +68,19 @@ mkXfceDerivation {
     patchShebangs xdt-gen-visibility
   '';
 
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "libxfce4windowing-";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Windowing concept abstraction library for X11 and Wayland";
+    homepage = "https://gitlab.xfce.org/xfce/libxfce4windowing";
     license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
