From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paisa: node 22 -> node 24
Date: Sun, 01 Nov 2026 20:08:56 +0000
Message-ID: <581906.patch.03eb0782af72@nixpkgs.nixlore.dev>
In-Reply-To: <581906@nixpkgs.nixlore.dev>
References: <581906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581906/commits/03eb0782af72fb062448ee9cdbb5e3da5ffc4054
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switches NodeJS 22 for NodeJS 24 (upcoming EOL) which also matches what
upstream pins. Also removes extra deps that are not needed (not building
native canvas bindings) anymore.
---
 pkgs/by-name/pa/paisa/package.nix | 39 ++++---------------------------
 1 file changed, 4 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index 632350ef19c2..04ec7bfc3fd4 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -3,23 +3,13 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_22,
+  nodejs_24,
   versionCheckHook,
-  node-gyp,
-  python3,
-  pkg-config,
-  cairo,
-  giflib,
-  libjpeg,
-  libpng,
-  librsvg,
-  pango,
-  pixman,
   nixosTests,
 }:
 
 let
-  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_22; };
+  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_24; };
 in
 buildGoModule (finalAttrs: {
   pname = "paisa";
@@ -41,31 +31,10 @@ buildGoModule (finalAttrs: {
 
     npmDepsHash = "sha256-QkYtUk/JhL+KC8/9uSd/oGjsjdmwZl47W2oZh3oRGGA=";
 
-    # canvas fails to build with Node 22 (upstream nan/V8 incompatibility).
-    # It is only used client-side via pdf-js, so the native binding is never
-    # loaded. Other install scripts in this tree are no-ops or re-run during
-    # `vite build`. See Automattic/node-canvas#2448.
+    # canvas fails to build with GCC 16 on Node 24. Paisa uses PDF.js in the
+    # browser, the optional native canvas binding is not needed.
     npmFlags = [ "--ignore-scripts" ];
 
-    buildInputs = [
-      # needed for building node-canvas from source which is a dependency of
-      # pdfjs
-      # https://github.com/Automattic/node-canvas/blob/master/Readme.md#compiling
-      cairo
-      giflib
-      libjpeg
-      libpng
-      librsvg
-      pango
-      pixman
-    ];
-
-    nativeBuildInputs = [
-      (python3.withPackages (ps: with ps; [ distutils ]))
-      pkg-config
-      node-gyp
-    ];
-
     postBuild = ''
       mkdir -p $out/web/
       cp -r web/static $out/web/
