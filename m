From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/40] xfce.tumbler: move to top-level
Date: Sat, 27 Dec 2025 02:31:15 +0000
Message-ID: <474484.patch.de1a24f7c8f0@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/de1a24f7c8f03e8bad1d3e819a7a157686e3c21e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tumbler/package.nix         | 94 +++++++++++++++++++++
 pkgs/desktops/xfce/core/tumbler/default.nix | 94 ---------------------
 pkgs/desktops/xfce/default.nix              |  3 +-
 3 files changed, 95 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/tu/tumbler/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/tumbler/default.nix

diff --git a/pkgs/by-name/tu/tumbler/package.nix b/pkgs/by-name/tu/tumbler/package.nix
new file mode 100644
index 000000000000..721c7601ef34
--- /dev/null
+++ b/pkgs/by-name/tu/tumbler/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsNoGuiHook,
+  ffmpegthumbnailer,
+  gdk-pixbuf,
+  glib,
+  freetype,
+  libgepub,
+  libgsf,
+  libheif,
+  libjxl,
+  libopenraw,
+  librsvg,
+  poppler,
+  gst_all_1,
+  webp-pixbuf-loader,
+  libxfce4util,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tumbler";
+  version = "4.20.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "tumbler";
+    tag = "tumbler-${finalAttrs.version}";
+    hash = "sha256-p4lAFNvCakqrsDa2FP0xbc/khx6eYqAlHwWkk8yEB7Y=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    libxfce4util
+    ffmpegthumbnailer
+    freetype
+    gdk-pixbuf
+    glib
+    gst_all_1.gst-plugins-base
+    libgepub # optional EPUB thumbnailer support
+    libgsf
+    libopenraw
+    poppler # technically the glib binding
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Thumbnailers
+      --prefix XDG_DATA_DIRS : "${
+        lib.makeSearchPath "share" [
+          libheif.out
+          libjxl
+          librsvg
+          webp-pixbuf-loader
+        ]
+      }"
+      # For heif-thumbnailer in heif.thumbnailer
+      --prefix PATH : "${lib.makeBinPath [ libheif ]}"
+    )
+  '';
+
+  # WrapGAppsHook won't touch this binary automatically, so we wrap manually.
+  postFixup = ''
+    wrapGApp $out/lib/tumbler-1/tumblerd
+  '';
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "tumbler-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "D-Bus thumbnailer service";
+    homepage = "https://gitlab.xfce.org/xfce/tumbler";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
deleted file mode 100644
index 721c7601ef34..000000000000
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsNoGuiHook,
-  ffmpegthumbnailer,
-  gdk-pixbuf,
-  glib,
-  freetype,
-  libgepub,
-  libgsf,
-  libheif,
-  libjxl,
-  libopenraw,
-  librsvg,
-  poppler,
-  gst_all_1,
-  webp-pixbuf-loader,
-  libxfce4util,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tumbler";
-  version = "4.20.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "tumbler";
-    tag = "tumbler-${finalAttrs.version}";
-    hash = "sha256-p4lAFNvCakqrsDa2FP0xbc/khx6eYqAlHwWkk8yEB7Y=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    xfce4-dev-tools
-    wrapGAppsNoGuiHook
-  ];
-
-  buildInputs = [
-    libxfce4util
-    ffmpegthumbnailer
-    freetype
-    gdk-pixbuf
-    glib
-    gst_all_1.gst-plugins-base
-    libgepub # optional EPUB thumbnailer support
-    libgsf
-    libopenraw
-    poppler # technically the glib binding
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # Thumbnailers
-      --prefix XDG_DATA_DIRS : "${
-        lib.makeSearchPath "share" [
-          libheif.out
-          libjxl
-          librsvg
-          webp-pixbuf-loader
-        ]
-      }"
-      # For heif-thumbnailer in heif.thumbnailer
-      --prefix PATH : "${lib.makeBinPath [ libheif ]}"
-    )
-  '';
-
-  # WrapGAppsHook won't touch this binary automatically, so we wrap manually.
-  postFixup = ''
-    wrapGApp $out/lib/tumbler-1/tumblerd
-  '';
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "tumbler-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "D-Bus thumbnailer service";
-    homepage = "https://gitlab.xfce.org/xfce/tumbler";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index b4b5b9ee720c..ec60a8e4d2ad 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,8 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      tumbler = callPackage ./core/tumbler { };
-
       xfce4-session = callPackage ./core/xfce4-session { };
 
       xfce4-settings = callPackage ./core/xfce4-settings { };
@@ -105,6 +103,7 @@ makeScopeWithSplicing' {
   thunar = lib.warnOnInstantiate "‘xfce.thunar’ was moved to top-level. Please use ‘pkgs.thunar’ directly" pkgs.thunar; # Added on 2025-12-26
   thunar-unwrapped = lib.warnOnInstantiate "‘xfce.thunar-unwrapped’ was moved to top-level. Please use ‘pkgs.thunar-unwrapped’ directly" pkgs.thunar-unwrapped; # Added on 2025-12-26
   thunar-volman = lib.warnOnInstantiate "‘xfce.thunar-volman’ was moved to top-level. Please use ‘pkgs.thunar-volman’ directly" pkgs.thunar-volman; # Added on 2025-12-26
+  tumbler = lib.warnOnInstantiate "‘xfce.tumbler’ was moved to top-level. Please use ‘pkgs.tumbler’ directly" pkgs.tumbler; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
