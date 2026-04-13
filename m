From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce4-settings: enable strictDeps
Date: Mon, 13 Apr 2026 19:58:57 +0000
Message-ID: <509698.patch.f87965d13e9c@nixpkgs.nixlore.dev>
In-Reply-To: <509698@nixpkgs.nixlore.dev>
References: <509698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509698/commits/f87965d13e9cc5f86232d55a0d754fcbff2d83d3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bashNonInteractive is added because lib/xfce4/settings/appearance-install-theme
has a shebang that needs patching.
---
 pkgs/by-name/xf/xfce4-settings/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/xf/xfce4-settings/package.nix b/pkgs/by-name/xf/xfce4-settings/package.nix
index 0bbda06c2a25..dba22d99d135 100644
--- a/pkgs/by-name/xf/xfce4-settings/package.nix
+++ b/pkgs/by-name/xf/xfce4-settings/package.nix
@@ -18,6 +18,8 @@
   libxfce4ui,
   libxfce4util,
   libxklavier,
+  libxml2,
+  bashNonInteractive,
   withXrandr ? true,
   upower,
   # Disabled by default on upstream and actually causes issues:
@@ -44,15 +46,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-EAiu29wctXg0EjdFVJOl+0nh1A0l2E44v+i/o5l/PQ8=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     gettext
     pkg-config
     xfce4-dev-tools
     wayland-scanner
     wrapGAppsHook3
+    libxml2
   ];
 
   buildInputs = [
+    bashNonInteractive
     xfce4-exo
     garcon
     glib
@@ -72,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withUpower [ upower ]
   ++ lib.optionals withColord [ colord ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--enable-maintainer-mode"
     "--enable-pluggable-dialogs"
