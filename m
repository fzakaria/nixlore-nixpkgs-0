From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mate-session-manager: 1.28.0 -> 1.28.2
Date: Sat, 14 Nov 2026 03:50:51 +0000
Message-ID: <587952.patch.4f466777cfb9@nixpkgs.nixlore.dev>
In-Reply-To: <587952@nixpkgs.nixlore.dev>
References: <587952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587952/commits/4f466777cfb9e52bd44910846a7626f2ded88f75
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-session-manager/compare/v1.28.0...v1.28.2
---
 .../ma/mate-session-manager/package.nix       | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mate-session-manager/package.nix b/pkgs/by-name/ma/mate-session-manager/package.nix
index cd8bdd5f2eea..13362e3a4ab7 100644
--- a/pkgs/by-name/ma/mate-session-manager/package.nix
+++ b/pkgs/by-name/ma/mate-session-manager/package.nix
@@ -1,9 +1,13 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
   pkg-config,
   gettext,
+  docbook-xsl-nons,
+  libxslt,
   xtrans,
   dbus-glib,
   systemdLibs,
@@ -14,6 +18,7 @@
   libepoxy,
   polkit,
   hicolor-icon-theme,
+  mate-common,
   mate-desktop,
   mate-screensaver,
   wrapGAppsHook3,
@@ -23,11 +28,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-session-manager";
-  version = "1.28.0";
+  version = "1.28.2";
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-session-manager-${finalAttrs.version}.tar.xz";
-    sha256 = "0yzkWVuh2mUpB3cgPyvIK9lzshSjoECAoe9caJkKLXs=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-session-manager";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-KoZ6HGw37JQ++QsFSJfYm5IwcYd5egUjKNGNpqX7N+4=";
   };
 
   patches = [
@@ -39,9 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
+    docbook-xsl-nons
+    libxslt # xsltproc
     xtrans
+    mate-common # mate-common.m4 macros
     wrapGAppsHook3
   ];
 
@@ -70,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.providedSessions = [ "mate" ];
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-session-manager";
     odd-unstable = true;
     rev-prefix = "v";
   };
