From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zathuraPkgs.zathura_core: cleanup and modernize
Date: Mon, 28 Sep 2026 22:58:34 +0000
Message-ID: <568046.patch.c82fd2885c2a@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046/commits/c82fd2885c2a9721b6c39675cf31b3c6d6e28b8c
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix tests and synchronize dependencies to upstream specification
---
 .../misc/zathura/core/default.nix             | 66 +++++++++----------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 07c8a6ce2bd8..d2e552ea3751 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -4,34 +4,31 @@
   fetchFromGitHub,
   meson,
   ninja,
-  wrapGAppsHook4,
+  gettext,
   pkg-config,
-  gitUpdater,
-  appstream-glib,
-  json-glib,
+  librsvg,
+  sphinx,
   desktop-file-utils,
-  python3,
+  appstream,
   gtk4,
+  glib,
   girara,
-  gettext,
-  gnome,
-  libheif,
-  libjxl,
-  libxml2,
-  xxhash,
-  check,
+  file, # libmagic
+  json-glib,
   sqlite,
-  glib,
-  texlive,
-  libintl,
+  xxhash,
+  texlive, # synctex
   libseccomp,
-  file,
-  librsvg,
-  gtk-mac-integration,
-  webp-pixbuf-loader,
   xvfb-run,
   weston,
+  wrapGAppsHook4,
   versionCheckHook,
+  gitUpdater,
+  zathura,
+  gnome,
+  libheif,
+  libjxl,
+  webp-pixbuf-loader,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,35 +62,33 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsysconfdir=/etc"
     (lib.mesonEnable "seccomp" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "landlock" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "tests-x11" finalAttrs.doCheck)
+    (lib.mesonEnable "tests-wayland" finalAttrs.doCheck)
   ];
 
   nativeBuildInputs = [
     meson
     ninja
+    gettext
     pkg-config
+    librsvg
+    sphinx
     desktop-file-utils
-    python3.pythonOnBuildForHost.pkgs.sphinx
-    gettext
+    appstream
     wrapGAppsHook4
-    libxml2
-    appstream-glib
   ];
 
   buildInputs = [
     gtk4
-    girara
-    libintl
-    sqlite
     glib
-    file
-    librsvg
-    check
+    girara
+    file # libmagic
     json-glib
-    texlive.bin.core
+    sqlite
     xxhash
+    texlive.bin.core # synctex
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
-  ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration;
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libseccomp ];
 
   # add support for more image formats
   env.GDK_PIXBUF_MODULE_FILE = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
@@ -115,7 +110,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    updateScript = gitUpdater { };
+    tests = {
+      inherit zathura;
+    };
+  };
 
   meta = {
     homepage = "https://pwmt.org/projects/zathura";
