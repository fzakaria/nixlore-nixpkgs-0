From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alttab: 1.7.1 -> 1.8.0
Date: Sun, 19 Apr 2026 00:00:18 +0000
Message-ID: <511271.patch.566499ca035a@nixpkgs.nixlore.dev>
In-Reply-To: <511271@nixpkgs.nixlore.dev>
References: <511271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511271/commits/566499ca035af27f35788d17d303026416458781
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes darwin build.

Changelog: https://github.com/sagb/alttab/releases/tag/v1.8.0
---
 pkgs/by-name/al/alttab/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index 3b5cfbdb99de..0fdecef2fedb 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   coreutils,
   fetchFromGitHub,
-  fetchpatch,
   autoconf,
   automake,
   pkg-config,
@@ -12,20 +11,20 @@
   libpng,
   uthash,
   which,
-  xnee,
   libxrender,
   libxrandr,
   libxpm,
   libxmu,
   libxft,
   libx11,
-  xprop,
+  xdotool,
   xeyes,
+  xprop,
   python3Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.7.1";
+  version = "1.8.0";
 
   pname = "alttab";
 
@@ -33,18 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sagb";
     repo = "alttab";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-1+hk0OeSriXPyefv3wOgeiW781PL4VP5Luvt+RS5jmg=";
+    hash = "sha256-ICVP2kxGTLzo77DTn+5gbxdyWSO6RH9EgolfrM3cBVQ=";
   };
 
-  patches = [
-    # Fix gcc-15 build failure: https://github.com/sagb/alttab/pull/178
-    (fetchpatch {
-      name = "gcc-15.patch";
-      url = "https://github.com/sagb/alttab/commit/665e3e369f74ab0075c22a46a3cb3a9f76bdd762.patch";
-      hash = "sha256-7l74kXs0bAyozBbgOEzDSY+4NE2pjdVfWda0XiPvCz4=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoconf
     automake
@@ -74,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     procps
     python3Packages.xvfbwrapper
     which
-    xnee
+    xdotool
     xeyes
     xprop
   ];
