From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nyxt: migrate to by-name
Date: Sat, 13 Jun 2026 19:07:00 +0000
Message-ID: <531445.patch.996529f04717@nixpkgs.nixlore.dev>
In-Reply-To: <531445@nixpkgs.nixlore.dev>
References: <531445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531445/commits/996529f04717c31158af5eed6b0a9e8ca852261a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../networking/browsers/nyxt/default.nix      | 131 ------------------
 pkgs/by-name/ny/nyxt/package.nix              | 131 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 131 insertions(+), 133 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/nyxt/default.nix
 create mode 100644 pkgs/by-name/ny/nyxt/package.nix

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
deleted file mode 100644
index 748b23df7be3..000000000000
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  stdenv,
-  lib,
-  testers,
-  wrapGAppsHook3,
-  fetchzip,
-  sbcl_2_4_6,
-  pkg-config,
-  libfixposix,
-  gobject-introspection,
-  gsettings-desktop-schemas,
-  glib-networking,
-  gtk3,
-  glib,
-  gdk-pixbuf,
-  cairo,
-  pango,
-  webkitgtk_4_1,
-  openssl,
-  sqlite,
-  gst_all_1,
-  xdg-utils,
-  xclip,
-  wl-clipboard,
-  nix-update-script,
-  nixosTests,
-  dejavu_fonts,
-  makeFontsConf,
-}:
-let
-  sbcl = sbcl_2_4_6;
-  customFontsConf = makeFontsConf {
-    fontDirectories = [
-      dejavu_fonts
-    ];
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nyxt";
-  version = "3.12.0";
-
-  src = fetchzip {
-    url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
-    hash = "sha256-T5p3OaWp28rny81ggdE9iXffmuh6wt6XSuteTOT8FLI=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-    pkg-config
-  ];
-
-  buildInputs = [
-    sbcl
-    libfixposix
-    gsettings-desktop-schemas
-    glib-networking
-    gtk3
-    webkitgtk_4_1
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    dejavu_fonts
-  ];
-
-  FONTCONFIG_FILE = customFontsConf;
-
-  # for cffi
-  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
-    glib
-    gobject-introspection
-    gdk-pixbuf
-    cairo
-    pango
-    gtk3
-    webkitgtk_4_1
-    openssl
-    sqlite
-    libfixposix
-  ];
-
-  postConfigure = ''
-    export CL_SOURCE_REGISTRY="$(pwd)/_build//"
-    export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)"
-    export PREFIX="$out"
-    export NYXT_VERSION="${finalAttrs.version}"
-  '';
-
-  # don't refresh from git
-  makeFlags = [
-    "all"
-    "NYXT_SUBMODULES=false"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
-    gappsWrapperArgs+=(--prefix PATH : "${
-      lib.makeBinPath [
-        xdg-utils
-        xclip
-        wl-clipboard
-      ]
-    }")
-    gappsWrapperArgs+=(--set FONTCONFIG_FILE "${customFontsConf}")
-  '';
-
-  # prevent corrupting core in exe
-  dontStrip = true;
-
-  passthru = {
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-    updateScript = nix-update-script { };
-    tests = { inherit (nixosTests) nyxt; };
-  };
-
-  meta = {
-    description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
-    mainProgram = "nyxt";
-    homepage = "https://nyxt.atlas.engineer";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      lewo
-      dariof4
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ny/nyxt/package.nix b/pkgs/by-name/ny/nyxt/package.nix
new file mode 100644
index 000000000000..748b23df7be3
--- /dev/null
+++ b/pkgs/by-name/ny/nyxt/package.nix
@@ -0,0 +1,131 @@
+{
+  stdenv,
+  lib,
+  testers,
+  wrapGAppsHook3,
+  fetchzip,
+  sbcl_2_4_6,
+  pkg-config,
+  libfixposix,
+  gobject-introspection,
+  gsettings-desktop-schemas,
+  glib-networking,
+  gtk3,
+  glib,
+  gdk-pixbuf,
+  cairo,
+  pango,
+  webkitgtk_4_1,
+  openssl,
+  sqlite,
+  gst_all_1,
+  xdg-utils,
+  xclip,
+  wl-clipboard,
+  nix-update-script,
+  nixosTests,
+  dejavu_fonts,
+  makeFontsConf,
+}:
+let
+  sbcl = sbcl_2_4_6;
+  customFontsConf = makeFontsConf {
+    fontDirectories = [
+      dejavu_fonts
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nyxt";
+  version = "3.12.0";
+
+  src = fetchzip {
+    url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
+    hash = "sha256-T5p3OaWp28rny81ggdE9iXffmuh6wt6XSuteTOT8FLI=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+    pkg-config
+  ];
+
+  buildInputs = [
+    sbcl
+    libfixposix
+    gsettings-desktop-schemas
+    glib-networking
+    gtk3
+    webkitgtk_4_1
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    dejavu_fonts
+  ];
+
+  FONTCONFIG_FILE = customFontsConf;
+
+  # for cffi
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath [
+    glib
+    gobject-introspection
+    gdk-pixbuf
+    cairo
+    pango
+    gtk3
+    webkitgtk_4_1
+    openssl
+    sqlite
+    libfixposix
+  ];
+
+  postConfigure = ''
+    export CL_SOURCE_REGISTRY="$(pwd)/_build//"
+    export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)"
+    export PREFIX="$out"
+    export NYXT_VERSION="${finalAttrs.version}"
+  '';
+
+  # don't refresh from git
+  makeFlags = [
+    "all"
+    "NYXT_SUBMODULES=false"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
+    gappsWrapperArgs+=(--prefix PATH : "${
+      lib.makeBinPath [
+        xdg-utils
+        xclip
+        wl-clipboard
+      ]
+    }")
+    gappsWrapperArgs+=(--set FONTCONFIG_FILE "${customFontsConf}")
+  '';
+
+  # prevent corrupting core in exe
+  dontStrip = true;
+
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) nyxt; };
+  };
+
+  meta = {
+    description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
+    mainProgram = "nyxt";
+    homepage = "https://nyxt.atlas.engineer";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      lewo
+      dariof4
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a39813ff274d..03b29adbd57f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2346,8 +2346,6 @@ with pkgs;
     withCloudUi = true;
   };
 
-  nyxt = callPackage ../applications/networking/browsers/nyxt { };
-
   nodejs = nodejs_24;
   nodejs-slim = nodejs-slim_24;
 
