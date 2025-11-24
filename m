From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] wsjtx: add update script
Date: Mon, 24 Nov 2025 19:05:44 +0000
Message-ID: <464656.patch.5dae7dbc7826@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/5dae7dbc782661f5cf668a67ff5b83df3a4116fe
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/wsjtx/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/wsjtx/default.nix b/pkgs/applications/radio/wsjtx/default.nix
index a42513cbf613..387604e423ef 100644
--- a/pkgs/applications/radio/wsjtx/default.nix
+++ b/pkgs/applications/radio/wsjtx/default.nix
@@ -5,6 +5,7 @@
   asciidoc,
   asciidoctor,
   cmake,
+  gitUpdater,
   pkg-config,
   fftw,
   fftwFloat,
@@ -21,13 +22,13 @@
   wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wsjtx";
   version = "2.7.0";
 
   src = fetchgit {
-    url = "http://git.code.sf.net/p/wsjt/wsjtx";
-    rev = "wsjtx-${version}";
+    url = "https://git.code.sf.net/p/wsjt/wsjtx";
+    rev = "wsjtx-${finalAttrs.version}";
     hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
   };
 
@@ -56,6 +57,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "wsjtx-";
+    ignoredVersions = "(-rc).*";
+  };
+
   meta = {
     description = "Weak-signal digital communication modes for amateur radio";
     longDescription = ''
@@ -73,4 +79,4 @@ stdenv.mkDerivation rec {
       numinit
     ];
   };
-}
+})
