From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] system-config-printer: move entry out of toplevel, use finalAttrs, strictDeps, and structuredAttrs
Date: Tue, 07 Jul 2026 22:29:32 +0000
Message-ID: <539397.patch.f26edb08cecc@nixpkgs.nixlore.dev>
In-Reply-To: <539397@nixpkgs.nixlore.dev>
References: <539397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539397/commits/f26edb08cecc8d20f092261b6ef7fa8b31010ef2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/system-config-printer/default.nix    | 21 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/system-config-printer/default.nix b/pkgs/tools/misc/system-config-printer/default.nix
index ef000562d406..529ee7f68aaf 100644
--- a/pkgs/tools/misc/system-config-printer/default.nix
+++ b/pkgs/tools/misc/system-config-printer/default.nix
@@ -9,7 +9,7 @@
   wrapGAppsHook3,
   docbook_xml_dtd_412,
   docbook_xsl,
-  libxml2,
+  libxml2Python,
   desktop-file-utils,
   libusb1,
   cups,
@@ -30,17 +30,24 @@
   fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
+let
+  libxml2 = libxml2Python;
+in
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "system-config-printer";
   version = "1.5.18";
 
   src = fetchFromGitHub {
     owner = "openPrinting";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-l3HEnYycP56vZWREWkAyHmcFgtu09dy4Ds65u7eqNZk=";
+    repo = "system-config-printer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l3HEnYycP56vZWREWkAyHmcFgtu09dy4Ds65u7eqNZk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   prePatch = ''
     # for automake
     touch README ChangeLog
@@ -53,7 +60,7 @@ stdenv.mkDerivation rec {
     # fix typeerror, remove on next release
     (fetchpatch {
       url = "https://github.com/OpenPrinting/system-config-printer/commit/399b3334d6519639cfe7f1c0457e2475b8ee5230.patch";
-      sha256 = "sha256-JCdGmZk2vRn3X1BDxOJaY3Aw8dr0ODVzi0oY20ZWfRs=";
+      hash = "sha256-JCdGmZk2vRn3X1BDxOJaY3Aw8dr0ODVzi0oY20ZWfRs=";
       excludes = [ "NEWS" ];
     })
 
@@ -145,4 +152,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aabb698ddef4..faff473666dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2927,9 +2927,7 @@ with pkgs;
 
   subzerod = with python3Packages; toPythonApplication subzerod;
 
-  system-config-printer = callPackage ../tools/misc/system-config-printer {
-    libxml2 = libxml2Python;
-  };
+  system-config-printer = callPackage ../tools/misc/system-config-printer { };
 
   tartube-yt-dlp = tartube.override {
     youtube-dl = yt-dlp;
