From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] treewide: rename all references to xorg.xtrans to xtrans
Date: Sat, 10 Jan 2026 21:51:57 +0000
Message-ID: <478832.patch.51e761a7ca49@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/51e761a7ca49a46c6bb9ca4dfc78f1c63d2cd1ff
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/bu/budgie-session/package.nix   | 4 ++--
 pkgs/by-name/ci/cinnamon-session/package.nix | 3 ++-
 pkgs/by-name/gn/gnome-session/package.nix    | 4 ++--
 pkgs/by-name/xs/xscope/package.nix           | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix        | 3 ++-
 5 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
index 93889789d360..307d6febde4a 100644
--- a/pkgs/by-name/bu/budgie-session/package.nix
+++ b/pkgs/by-name/bu/budgie-session/package.nix
@@ -24,7 +24,7 @@
   makeWrapper,
   nix-update-script,
   systemd,
-  xorg,
+  xtrans,
   libepoxy,
   bash,
 }:
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libICE
     gnome-desktop
     json-glib
-    xorg.xtrans
+    xtrans
     adwaita-icon-theme
     gnome-settings-daemon
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 501f001979c2..3c742423ad97 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -18,6 +18,7 @@
   wrapGAppsHook3,
   xapp,
   xorg,
+  xtrans,
   libexecinfo,
   pango,
 }:
@@ -59,7 +60,7 @@ stdenv.mkDerivation rec {
 
     xorg.libXtst
     xorg.libXrender
-    xorg.xtrans
+    xtrans
 
     # other (not meson.build)
     cinnamon-settings-daemon
diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
index 0d43c58ba7eb..4fc3f41a0ed4 100644
--- a/pkgs/by-name/gn/gnome-session/package.nix
+++ b/pkgs/by-name/gn/gnome-session/package.nix
@@ -25,7 +25,7 @@
   libxslt,
   gettext,
   systemd,
-  xorg,
+  xtrans,
   libepoxy,
   gnome-session-ctl,
   wrapGAppsHook4,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libICE
     gnome-desktop
     json-glib
-    xorg.xtrans
+    xtrans
     adwaita-icon-theme
     gnome-settings-daemon
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/xs/xscope/package.nix b/pkgs/by-name/xs/xscope/package.nix
index 71f766571413..1a0d9d63a495 100644
--- a/pkgs/by-name/xs/xscope/package.nix
+++ b/pkgs/by-name/xs/xscope/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   util-macros,
   xorg,
+  xtrans,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xorg.libXt
-    xorg.xtrans
+    xtrans
   ];
 
   meta = {
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 0be11254c5bd..97264a6c1d88 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  xtrans,
   xorgproto,
   xauth,
   pixman,
@@ -93,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     mesa-gl-headers # for -DTVNC_SYSTEMX11=1
     pixman # for -DTVNC_SYSTEMX11=1
     xorgproto
-    xorg.xtrans # for -DTVNC_SYSTEMX11=1
+    xtrans # for -DTVNC_SYSTEMX11=1
   ];
 
   postPatch = ''
