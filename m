From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-terminal: 1.28.1 -> 1.28.2
Date: Sat, 14 Mar 2026 04:53:44 +0000
Message-ID: <499753.patch.fd87435c13a1@nixpkgs.nixlore.dev>
In-Reply-To: <499753@nixpkgs.nixlore.dev>
References: <499753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499753/commits/fd87435c13a1d722953c2bac84ce9442d5074366
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-terminal/compare/v1.28.1...v1.28.2
---
 pkgs/by-name/ma/mate-terminal/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mate-terminal/package.nix b/pkgs/by-name/ma/mate-terminal/package.nix
index 050cefb0b611..e8fa693c58d5 100644
--- a/pkgs/by-name/ma/mate-terminal/package.nix
+++ b/pkgs/by-name/ma/mate-terminal/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  mate-common,
   pkg-config,
   gettext,
   itstool,
@@ -11,27 +14,35 @@
   vte,
   pcre2,
   wrapGAppsHook3,
+  yelp-tools,
   gitUpdater,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-terminal";
-  version = "1.28.1";
+  version = "1.28.2";
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-terminal-${finalAttrs.version}.tar.xz";
-    sha256 = "8TXrGp4q4ieY7LLcGRT9tM/XdOa7ZcAVK+N8xslGnpI=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-terminal";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-tyYHMn+qwytpSNUZg4xfwnuVClxj2IcyB4C4Dsn+1Nc=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
     gettext
     itstool
+    mate-common # mate-common.m4 macros
     pkg-config
     libxml2 # xmllint
     wrapGAppsHook3
+    yelp-tools
   ];
 
   buildInputs = [
@@ -44,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-terminal";
     odd-unstable = true;
     rev-prefix = "v";
   };
