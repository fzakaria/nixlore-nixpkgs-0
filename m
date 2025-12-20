From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-menus: 1.28.0 -> 1.28.1
Date: Sat, 20 Dec 2025 01:45:32 +0000
Message-ID: <472576.patch.43044617bb19@nixpkgs.nixlore.dev>
In-Reply-To: <472576@nixpkgs.nixlore.dev>
References: <472576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472576/commits/43044617bb19b9f658b6c42fbf381b7f53effab5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-menus/compare/v1.28.0...v1.28.1
(cherry picked from commit a18e3df5c7476d49a112ef4b1e739cef89ca1e09)
---
 pkgs/desktops/mate/mate-menus/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/mate/mate-menus/default.nix b/pkgs/desktops/mate/mate-menus/default.nix
index 9a8a2c1ddcf5..4ae59c13f4d0 100644
--- a/pkgs/desktops/mate/mate-menus/default.nix
+++ b/pkgs/desktops/mate/mate-menus/default.nix
@@ -1,28 +1,35 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
   pkg-config,
   gettext,
   glib,
   gobject-introspection,
+  mate-common,
   python3,
   mateUpdateScript,
 }:
 
 stdenv.mkDerivation rec {
   pname = "mate-menus";
-  version = "1.28.0";
+  version = "1.28.1";
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "z0DHXH1vCq0dSWmCj8YgJcYiK8aoTwu51urX5FlwUI0=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-menus";
+    tag = "v${version}";
+    hash = "sha256-GAc9DPsXdswmyNKlbY6cyHBWO2OSKCBygtzttNHN/p4=";
   };
-
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
     gobject-introspection
+    mate-common # mate-common.m4 macros
   ];
 
   buildInputs = [
