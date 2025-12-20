From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xfce.libxfce4ui: Move away from mkXfceDerivation
Date: Sat, 20 Dec 2025 12:28:32 +0000
Message-ID: <472696.patch.24c4005623e7@nixpkgs.nixlore.dev>
In-Reply-To: <472696@nixpkgs.nixlore.dev>
References: <472696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472696/commits/24c4005623e732f7593edb186755500852d84297
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 .../desktops/xfce/core/libxfce4ui/default.nix | 39 ++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4ui/default.nix b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
index 61b35a9ca7a4..c809c5cd15d6 100644
--- a/pkgs/desktops/xfce/core/libxfce4ui/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
@@ -1,8 +1,12 @@
 {
   stdenv,
-  mkXfceDerivation,
   lib,
+  fetchFromGitLab,
+  gettext,
   perl,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
   libICE,
   libSM,
   libepoxy,
@@ -18,17 +22,32 @@
   buildPackages,
   gobject-introspection,
   vala,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "libxfce4ui";
   version = "4.20.2";
 
-  sha256 = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "libxfce4ui";
+    tag = "libxfce4ui-${finalAttrs.version}";
+    hash = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
+  };
 
   nativeBuildInputs = [
+    gettext
     perl
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
@@ -51,16 +70,26 @@ mkXfceDerivation {
   ];
 
   configureFlags = [
+    "--enable-maintainer-mode"
     "--with-vendor-info=NixOS"
   ];
 
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "libxfce4ui-";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Widgets library for Xfce";
+    homepage = "https://gitlab.xfce.org/xfce/libxfce4ui";
     mainProgram = "xfce4-about";
     license = with lib.licenses; [
       lgpl2Plus
       lgpl21Plus
     ];
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
