From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/52] mate.atril: move to top-level
Date: Sun, 08 Feb 2026 21:24:50 +0000
Message-ID: <488488.patch.9aa1dd219ea2@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/9aa1dd219ea2cab9ec08f64050a90b70d50f507a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atril/package.nix    | 103 +++++++++++++++++++++++++++
 pkgs/desktops/mate/atril/default.nix | 103 ---------------------------
 pkgs/desktops/mate/default.nix       |  10 ++-
 3 files changed, 111 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/at/atril/package.nix
 delete mode 100644 pkgs/desktops/mate/atril/default.nix

diff --git a/pkgs/by-name/at/atril/package.nix b/pkgs/by-name/at/atril/package.nix
new file mode 100644
index 000000000000..a49be99b9381
--- /dev/null
+++ b/pkgs/by-name/at/atril/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  gtk-doc,
+  gettext,
+  yelp-tools,
+  caja,
+  gtk3,
+  glib,
+  libxml2,
+  libarchive,
+  libsecret,
+  poppler,
+  mate-desktop,
+  itstool,
+  hicolor-icon-theme,
+  texlive,
+  wrapGAppsHook3,
+  enableEpub ? true,
+  webkitgtk_4_1,
+  enableDjvu ? true,
+  djvulibre,
+  enablePostScript ? true,
+  libspectre,
+  enableXps ? true,
+  libgxps,
+  enableImages ? false,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "atril";
+  version = "1.28.3";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "atril";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-y+J/goOl5ol3j0ySLkyQSndS8zc+dOKhyrPv0FmVkZg=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gtk-doc
+    itstool
+    pkg-config
+    gettext
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    caja
+    gtk3
+    glib
+    libarchive
+    libsecret
+    libxml2
+    poppler
+    mate-desktop
+    hicolor-icon-theme
+    texlive.bin.core # for synctex, used by the pdf back-end
+  ]
+  ++ lib.optionals enableDjvu [ djvulibre ]
+  ++ lib.optionals enableEpub [ webkitgtk_4_1 ]
+  ++ lib.optionals enablePostScript [ libspectre ]
+  ++ lib.optionals enableXps [ libgxps ];
+
+  configureFlags =
+    [ ]
+    ++ lib.optionals enableDjvu [ "--enable-djvu" ]
+    ++ lib.optionals enableEpub [
+      # FIXME: We ship this with non-existent fallback mathjax-directory
+      # because `MathJax.js` is only available in MathJax 2.7.x.
+      "--enable-epub"
+    ]
+    ++ lib.optionals enablePostScript [ "--enable-ps" ]
+    ++ lib.optionals enableXps [ "--enable-xps" ]
+    ++ lib.optionals enableImages [ "--enable-pixbuf" ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  makeFlags = [ "cajaextensiondir=$$out/lib/caja/extensions-2.0" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Simple multi-page document viewer for the MATE desktop";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
deleted file mode 100644
index a49be99b9381..000000000000
--- a/pkgs/desktops/mate/atril/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  autoreconfHook,
-  gtk-doc,
-  gettext,
-  yelp-tools,
-  caja,
-  gtk3,
-  glib,
-  libxml2,
-  libarchive,
-  libsecret,
-  poppler,
-  mate-desktop,
-  itstool,
-  hicolor-icon-theme,
-  texlive,
-  wrapGAppsHook3,
-  enableEpub ? true,
-  webkitgtk_4_1,
-  enableDjvu ? true,
-  djvulibre,
-  enablePostScript ? true,
-  libspectre,
-  enableXps ? true,
-  libgxps,
-  enableImages ? false,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "atril";
-  version = "1.28.3";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "atril";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-y+J/goOl5ol3j0ySLkyQSndS8zc+dOKhyrPv0FmVkZg=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gtk-doc
-    itstool
-    pkg-config
-    gettext
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    caja
-    gtk3
-    glib
-    libarchive
-    libsecret
-    libxml2
-    poppler
-    mate-desktop
-    hicolor-icon-theme
-    texlive.bin.core # for synctex, used by the pdf back-end
-  ]
-  ++ lib.optionals enableDjvu [ djvulibre ]
-  ++ lib.optionals enableEpub [ webkitgtk_4_1 ]
-  ++ lib.optionals enablePostScript [ libspectre ]
-  ++ lib.optionals enableXps [ libgxps ];
-
-  configureFlags =
-    [ ]
-    ++ lib.optionals enableDjvu [ "--enable-djvu" ]
-    ++ lib.optionals enableEpub [
-      # FIXME: We ship this with non-existent fallback mathjax-directory
-      # because `MathJax.js` is only available in MathJax 2.7.x.
-      "--enable-epub"
-    ]
-    ++ lib.optionals enablePostScript [ "--enable-ps" ]
-    ++ lib.optionals enableXps [ "--enable-xps" ]
-    ++ lib.optionals enableImages [ "--enable-pixbuf" ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  makeFlags = [ "cajaextensiondir=$$out/lib/caja/extensions-2.0" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Simple multi-page document viewer for the MATE desktop";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 1ba36fe6051d..f6e52fb4da8d 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -1,4 +1,8 @@
-{ pkgs, lib }:
+{
+  pkgs,
+  lib,
+  config,
+}:
 
 let
   packages =
@@ -17,7 +21,6 @@ let
           url = if url == null then "https://git.mate-desktop.org/${pname}" else url;
         };
 
-      atril = callPackage ./atril { };
       caja = callPackage ./caja { };
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
@@ -122,3 +125,6 @@ let
 
 in
 lib.makeScope pkgs.newScope packages
+// lib.optionalAttrs config.allowAliases {
+  atril = lib.warnOnInstantiate "‘mate.atril’ was moved to top-level. Please use ‘pkgs.atril’ directly" pkgs.atril; # Added on 2026-02-08
+}
