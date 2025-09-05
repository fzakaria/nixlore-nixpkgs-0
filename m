From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: 8.6.0 -> 8.7.0, fix cuda build
Date: Fri, 05 Sep 2025 16:10:23 +0000
Message-ID: <440463.patch.2ee903023054@nixpkgs.nixlore.dev>
In-Reply-To: <440463@nixpkgs.nixlore.dev>
References: <440463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440463/commits/2ee903023054d67c400d2cee2ce5f7bb35766286
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://invent.kde.org/graphics/digikam/-/blob/v8.7.0/NEWS
fixes #426836
---
 pkgs/by-name/di/digikam/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 9c0d01fd5838..d322d8b807bf 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -4,7 +4,6 @@
   lib,
   fetchFromGitLab,
   fetchgit,
-  fetchpatch,
 
   cmake,
   ninja,
@@ -63,25 +62,18 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "digikam";
-  version = "8.6.0";
+  version = "8.7.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "digikam";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-CMyvNOAlIqD6OeqUquQ+/sOiBXmEowZe3/qmaXxh0X0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9t6tXrege3A5x5caUEfho23Pin7dON+e6x94rXC8XYE=";
   };
 
   patches = [
     ./disable-tests-download.patch
-
-    # Fix build with Qt 6.9
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/graphics/digikam/-/commit/325b19fc7f0d04cdc1308f235c207c1ab43e945d.patch";
-      hash = "sha256-bsxaNuLuU9MyDRmenOqO4JuzsbpUvfKQwcSCDfLHoWQ=";
-    })
   ];
 
   strictDeps = true;
@@ -104,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   # build inputs.
 
   buildInputs = [
-    opencv
+    opencv.cxxdev
     libtiff
     libpng
     # TODO: Figure out how on earth to get it to pick up libjpeg8 for
