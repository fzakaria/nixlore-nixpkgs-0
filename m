From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-control-center: 1.28.0 -> 1.28.1
Date: Thu, 11 Sep 2025 14:14:29 +0000
Message-ID: <442047.patch.95f844a04205@nixpkgs.nixlore.dev>
In-Reply-To: <442047@nixpkgs.nixlore.dev>
References: <442047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442047/commits/95f844a04205578d647f296029317c0d8b032b4f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-control-center/compare/v1.28.0...v1.28.1

Upstream is (still) experiencing problems releasing tarballs, so switch to fetchFromGitHub for now.
---
 .../mate/mate-control-center/default.nix      | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/mate/mate-control-center/default.nix b/pkgs/desktops/mate/mate-control-center/default.nix
index cc18019d0332..4a4126538b12 100644
--- a/pkgs/desktops/mate/mate-control-center/default.nix
+++ b/pkgs/desktops/mate/mate-control-center/default.nix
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
   itstool,
@@ -21,6 +23,7 @@
   gtk3,
   polkit,
   marco,
+  mate-common,
   mate-desktop,
   mate-menus,
   mate-panel,
@@ -29,24 +32,31 @@
   systemd,
   hicolor-icon-theme,
   wrapGAppsHook3,
+  yelp-tools,
   mateUpdateScript,
 }:
 
 stdenv.mkDerivation rec {
   pname = "mate-control-center";
-  version = "1.28.0";
+  version = "1.28.1";
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "6/LHBP1SSNwvmDb/KQKIae8p1QVJB8xhVzS2ODp5FLw=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-control-center";
+    tag = "v${version}";
+    hash = "sha256-rsEu3Ig6GxqPOvAFOXhkEoXM+etyjWpQWHGOsA+myJs=";
   };
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
     itstool
     desktop-file-utils
+    mate-common # mate-common.m4 macros
     wrapGAppsHook3
+    yelp-tools
   ];
 
   buildInputs = [
