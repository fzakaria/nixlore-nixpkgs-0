From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-indicator-applet: 1.28.0 -> 1.28.1
Date: Sat, 24 Oct 2026 09:47:43 +0000
Message-ID: <578232.patch.86b34ac9d436@nixpkgs.nixlore.dev>
In-Reply-To: <578232@nixpkgs.nixlore.dev>
References: <578232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578232/commits/86b34ac9d4362169646d92ed48fb4b222d5e83b7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-indicator-applet/compare/v1.28.0...v1.28.1
---
 .../ma/mate-indicator-applet/package.nix      | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mate-indicator-applet/package.nix b/pkgs/by-name/ma/mate-indicator-applet/package.nix
index e3137e73cac6..ce6e5cc7c506 100644
--- a/pkgs/by-name/ma/mate-indicator-applet/package.nix
+++ b/pkgs/by-name/ma/mate-indicator-applet/package.nix
@@ -1,11 +1,14 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
   pkg-config,
   gettext,
   gtk3,
   libayatana-indicator,
+  mate-common,
   mate-panel,
   hicolor-icon-theme,
   wrapGAppsHook3,
@@ -14,11 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-indicator-applet";
-  version = "1.28.0";
+  version = "1.28.1";
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-indicator-applet-${finalAttrs.version}.tar.xz";
-    sha256 = "zrPXA5cKPlWNfNffCxwhceOvdSolSVrO0uIiwemtSc0=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-indicator-applet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lI4iiOUc7AZHGFH5Xp1UsAoT1U11WvSgVrSXFS29RNQ=";
   };
 
   postPatch = ''
@@ -28,8 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
+    mate-common
     wrapGAppsHook3
   ];
 
@@ -45,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-indicator-applet";
     odd-unstable = true;
     rev-prefix = "v";
   };
