From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mate-media: 1.28.1 -> 1.28.2
Date: Sat, 14 Nov 2026 03:50:50 +0000
Message-ID: <587952.patch.e375e1bce483@nixpkgs.nixlore.dev>
In-Reply-To: <587952@nixpkgs.nixlore.dev>
References: <587952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587952/commits/e375e1bce48367b0f208231de0a8b29398d70f0b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-media/compare/v1.28.1...v1.28.2
---
 pkgs/by-name/ma/mate-media/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mate-media/package.nix b/pkgs/by-name/ma/mate-media/package.nix
index b3c785487a11..7900aba7738c 100644
--- a/pkgs/by-name/ma/mate-media/package.nix
+++ b/pkgs/by-name/ma/mate-media/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
   pkg-config,
   gettext,
   libtool,
@@ -10,6 +12,7 @@
   libcanberra-gtk3,
   libmatemixer,
   libxml2,
+  mate-common,
   mate-desktop,
   mate-panel,
   wayland,
@@ -19,21 +22,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-media";
-  version = "1.28.1";
+  version = "1.28.2";
   outputs = [
     "out"
     "man"
   ];
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-media-${finalAttrs.version}.tar.xz";
-    sha256 = "vNwQLiL2P1XmMWbVxwjpHBE1cOajCodDRaiGCeg6mRI=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-media";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vJGR/9uTzmJM5ZdMhONGbkvCa08hH5LBHo+i6PRgsIw=";
   };
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
     libtool
+    mate-common # mate-common.m4 macros
     wrapGAppsHook3
   ];
 
@@ -53,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-media";
     odd-unstable = true;
     rev-prefix = "v";
   };
