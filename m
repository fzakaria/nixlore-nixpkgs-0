From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] zathuraPkgs.zathura_mupdf: cleanup and modernize
Date: Mon, 28 Sep 2026 22:58:37 +0000
Message-ID: <568046.patch.b7f3a86ecaaf@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046/commits/b7f3a86ecaaff1d3267c956096134b8b305241b5
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- synchronize dependencies to upstream specification
- add strictDeps and __structuredAttrs
---
 .../misc/zathura/pdf-mupdf/default.nix        | 45 ++++++-------------
 1 file changed, 14 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
index 65349557e33f..45ef09a11a12 100644
--- a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
+++ b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
@@ -1,25 +1,17 @@
 {
-  stdenv,
   lib,
+  stdenv,
+  fetchFromGitHub,
   meson,
   ninja,
-  fetchFromGitHub,
-  cairo,
-  girara,
-  gtk-mac-integration,
-  gumbo,
-  jbig2dec,
-  libjpeg,
-  mupdf,
-  openjpeg,
   pkg-config,
-  zathura_core,
-  tesseract,
-  leptonica,
-  mujs,
   desktop-file-utils,
   appstream,
-  appstream-glib,
+  zathura_core,
+  girara,
+  mupdf,
+  glib,
+  cairo,
   gitUpdater,
 }:
 
@@ -27,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2026.07.18";
   pname = "zathura-pdf-mupdf";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "pwmt";
     repo = "zathura-pdf-mupdf";
@@ -40,30 +35,18 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     desktop-file-utils
     appstream
-    appstream-glib
   ];
 
   buildInputs = [
-    cairo
+    zathura_core
     girara
-    gumbo
-    jbig2dec
-    libjpeg
     mupdf
-    openjpeg
-    zathura_core
-    tesseract
-    leptonica
-    mujs
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration;
+    glib
+    cairo
+  ];
 
   env.PKG_CONFIG_ZATHURA_PLUGINDIR = "lib/zathura";
 
-  postPatch = ''
-    sed -i -e '/^mupdfthird =/d' -e 's/, mupdfthird//g' meson.build
-  '';
-
   passthru.updateScript = gitUpdater { };
 
   meta = {
