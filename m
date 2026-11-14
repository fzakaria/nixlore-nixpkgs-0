From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mate-system-monitor: 1.28.1 -> 1.28.2
Date: Sat, 14 Nov 2026 03:50:52 +0000
Message-ID: <587952.patch.228977b33ce2@nixpkgs.nixlore.dev>
In-Reply-To: <587952@nixpkgs.nixlore.dev>
References: <587952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587952/commits/228977b33ce22e199f50a85f3e8f89043fb764b6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-system-monitor/compare/v1.28.1...v1.28.2
---
 .../ma/mate-system-monitor/package.nix        | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mate-system-monitor/package.nix b/pkgs/by-name/ma/mate-system-monitor/package.nix
index 51c664fded17..beae467ce694 100644
--- a/pkgs/by-name/ma/mate-system-monitor/package.nix
+++ b/pkgs/by-name/ma/mate-system-monitor/package.nix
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
@@ -12,27 +14,35 @@
   polkit,
   systemdLibs,
   wrapGAppsHook3,
+  mate-common,
   mate-desktop,
+  yelp-tools,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-system-monitor";
-  version = "1.28.1";
+  version = "1.28.2";
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-system-monitor-${finalAttrs.version}.tar.xz";
-    sha256 = "QtZj1rkPtTYevBP2VHmD1vHirHXcKuTxysbqYymWWiU=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-system-monitor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aGjqpEIj5J9XQJ/XM33ByAS47ev5EW736JzrLERzNIc=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     pkg-config
     gettext
     itstool
     libxml2 # xmllint
+    mate-common # mate-common.m4 macros
     wrapGAppsHook3
+    yelp-tools
   ];
 
   buildInputs = [
@@ -53,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-system-monitor";
     odd-unstable = true;
     rev-prefix = "v";
   };
