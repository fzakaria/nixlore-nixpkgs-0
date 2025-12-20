From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xfce.garcon: Move away from mkXfceDerivation
Date: Sat, 20 Dec 2025 12:28:31 +0000
Message-ID: <472696.patch.8da3770dcbb5@nixpkgs.nixlore.dev>
In-Reply-To: <472696@nixpkgs.nixlore.dev>
References: <472696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472696/commits/8da3770dcbb5415fb738e84bf5132edf751ecc06
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the diff when build system change comes.
mkXfceDerivation is generally pointless with meson.
---
 pkgs/desktops/xfce/core/garcon/default.nix | 41 ++++++++++++++++++----
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/core/garcon/default.nix b/pkgs/desktops/xfce/core/garcon/default.nix
index 54bd89e0b3e2..49d1a7badb5b 100644
--- a/pkgs/desktops/xfce/core/garcon/default.nix
+++ b/pkgs/desktops/xfce/core/garcon/default.nix
@@ -1,7 +1,10 @@
 {
   stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
   gtk3,
   libxfce4ui,
   libxfce4util,
@@ -10,16 +13,32 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   buildPackages,
   gobject-introspection,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "xfce";
+stdenv.mkDerivation (finalAttrs: {
   pname = "garcon";
   version = "4.20.0";
 
-  sha256 = "sha256-MeZkDb2QgGMaloO6Nwlj9JmZByepd6ERqpAWqrVv1xw=";
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "garcon";
+    tag = "garcon-${finalAttrs.version}";
+    hash = "sha256-MeZkDb2QgGMaloO6Nwlj9JmZByepd6ERqpAWqrVv1xw=";
+  };
 
-  nativeBuildInputs = lib.optionals withIntrospection [
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+  ]
+  ++ lib.optionals withIntrospection [
     gobject-introspection
   ];
 
@@ -29,12 +48,22 @@ mkXfceDerivation {
     libxfce4util
   ];
 
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "garcon-";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Xfce menu support library";
+    homepage = "https://gitlab.xfce.org/xfce/garcon";
     license = with lib.licenses; [
       lgpl2Only
       fdl11Only
     ];
+    platforms = lib.platforms.linux;
     teams = [ lib.teams.xfce ];
   };
-}
+})
