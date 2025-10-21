From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] pragha: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:37 +0000
Message-ID: <454032.patch.ed5d911fafe7@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/ed5d911fafe738234b1046b7d611cfc665d80e74
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pragha/default.nix | 124 --------------------
 pkgs/by-name/pr/pragha/package.nix         | 125 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 125 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/applications/audio/pragha/default.nix
 create mode 100644 pkgs/by-name/pr/pragha/package.nix

diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
deleted file mode 100644
index a96b037d8c5b..000000000000
--- a/pkgs/applications/audio/pragha/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  lib,
-  intltool,
-  mkDerivation,
-  installShellFiles,
-  pkg-config,
-  fetchFromGitHub,
-  dbus-glib,
-  desktop-file-utils,
-  hicolor-icon-theme,
-  qtbase,
-  sqlite,
-  taglib,
-  zlib,
-  gtk3,
-  libpeas,
-  libcddb,
-  libcdio,
-  gst_all_1,
-  withGstPlugins ? true,
-  glyr,
-  withGlyr ? true,
-  liblastfmSF,
-  withLastfm ? true,
-  libcdio-paranoia,
-  withCD ? true,
-  keybinder3,
-  withKeybinder ? false,
-  libnotify,
-  withLibnotify ? false,
-  libsoup_2_4,
-  withLibsoup ? false,
-  libgudev,
-  withGudev ? false, # experimental
-  libmtp,
-  withMtp ? false, # experimental
-  xfce,
-  withXfce4ui ? false,
-  totem-pl-parser,
-  withTotemPlParser ? false,
-# , grilo, withGrilo ? false
-# , rygel, withRygel ? true
-}:
-
-assert withGlyr -> withLastfm;
-assert withLastfm -> withCD;
-
-mkDerivation rec {
-  pname = "pragha";
-  version = "1.3.99.1";
-
-  src = fetchFromGitHub {
-    owner = "pragha-music-player";
-    repo = "pragha";
-    rev = "v${version}";
-    sha256 = "sha256-C4zh2NHqP4bwKMi5s+3AfEtKqxRlzL66H8OyNonGzxE=";
-  };
-
-  nativeBuildInputs = [
-    intltool
-    pkg-config
-    xfce.xfce4-dev-tools
-    desktop-file-utils
-    installShellFiles
-  ];
-
-  buildInputs =
-    with gst_all_1;
-    [
-      dbus-glib
-      gstreamer
-      gst-plugins-base
-      gtk3
-      hicolor-icon-theme
-      libpeas
-      qtbase
-      sqlite
-      taglib
-      zlib
-    ]
-    ++ lib.optionals withGstPlugins [
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-    ]
-    ++ lib.optionals withCD [
-      libcddb
-      libcdio
-      libcdio-paranoia
-    ]
-    ++ lib.optional withGudev libgudev
-    ++ lib.optional withKeybinder keybinder3
-    ++ lib.optional withLibnotify libnotify
-    ++ lib.optional withLastfm liblastfmSF
-    ++ lib.optional withGlyr glyr
-    ++ lib.optional withLibsoup libsoup_2_4
-    ++ lib.optional withMtp libmtp
-    ++ lib.optional withXfce4ui xfce.libxfce4ui
-    ++ lib.optional withTotemPlParser totem-pl-parser
-  # ++ lib.optional withGrilo grilo
-  # ++ lib.optional withRygel rygel
-  ;
-
-  CFLAGS = [ "-DHAVE_PARANOIA_NEW_INCLUDES" ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev gst_all_1.gst-plugins-base}/include/gstreamer-1.0";
-
-  postInstall = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-
-    install -m 444 data/${pname}.desktop $out/share/applications
-    install -d $out/share/pixmaps
-    installManPage data/${pname}.1
-  '';
-
-  meta = with lib; {
-    description = "Lightweight GTK+ music manager - fork of Consonance Music Manager";
-    mainProgram = "pragha";
-    homepage = "https://pragha-music-player.github.io/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ mbaeten ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
new file mode 100644
index 000000000000..067359851eb7
--- /dev/null
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  intltool,
+  installShellFiles,
+  pkg-config,
+  fetchFromGitHub,
+  dbus-glib,
+  desktop-file-utils,
+  hicolor-icon-theme,
+  sqlite,
+  taglib,
+  zlib,
+  gtk3,
+  libpeas,
+  libcddb,
+  libcdio,
+  gst_all_1,
+  libsForQt5,
+  withGstPlugins ? true,
+  glyr,
+  withGlyr ? true,
+  liblastfmSF,
+  withLastfm ? true,
+  libcdio-paranoia,
+  withCD ? true,
+  keybinder3,
+  withKeybinder ? false,
+  libnotify,
+  withLibnotify ? false,
+  libsoup_2_4,
+  withLibsoup ? false,
+  libgudev,
+  withGudev ? false, # experimental
+  libmtp,
+  withMtp ? false, # experimental
+  xfce,
+  withXfce4ui ? false,
+  totem-pl-parser,
+  withTotemPlParser ? false,
+# , grilo, withGrilo ? false
+# , rygel, withRygel ? true
+}:
+
+assert withGlyr -> withLastfm;
+assert withLastfm -> withCD;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pragha";
+  version = "1.3.99.1";
+
+  src = fetchFromGitHub {
+    owner = "pragha-music-player";
+    repo = "pragha";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C4zh2NHqP4bwKMi5s+3AfEtKqxRlzL66H8OyNonGzxE=";
+  };
+
+  nativeBuildInputs = [
+    intltool
+    pkg-config
+    xfce.xfce4-dev-tools
+    desktop-file-utils
+    installShellFiles
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    with gst_all_1;
+    [
+      dbus-glib
+      gstreamer
+      gst-plugins-base
+      gtk3
+      hicolor-icon-theme
+      libpeas
+      libsForQt5.qtbase
+      sqlite
+      taglib
+      zlib
+    ]
+    ++ lib.optionals withGstPlugins [
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+    ]
+    ++ lib.optionals withCD [
+      libcddb
+      libcdio
+      libcdio-paranoia
+    ]
+    ++ lib.optional withGudev libgudev
+    ++ lib.optional withKeybinder keybinder3
+    ++ lib.optional withLibnotify libnotify
+    ++ lib.optional withLastfm liblastfmSF
+    ++ lib.optional withGlyr glyr
+    ++ lib.optional withLibsoup libsoup_2_4
+    ++ lib.optional withMtp libmtp
+    ++ lib.optional withXfce4ui xfce.libxfce4ui
+    ++ lib.optional withTotemPlParser totem-pl-parser
+  # ++ lib.optional withGrilo grilo
+  # ++ lib.optional withRygel rygel
+  ;
+
+  CFLAGS = [ "-DHAVE_PARANOIA_NEW_INCLUDES" ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev gst_all_1.gst-plugins-base}/include/gstreamer-1.0";
+
+  postInstall = ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+
+    install -m 444 data/pragha.desktop $out/share/applications
+    install -d $out/share/pixmaps
+    installManPage data/pragha.1
+  '';
+
+  meta = {
+    description = "Lightweight GTK+ music manager - fork of Consonance Music Manager";
+    mainProgram = "pragha";
+    homepage = "https://pragha-music-player.github.io/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ mbaeten ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 139fcdbf8766..104ff7b6ca1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11858,8 +11858,6 @@ with pkgs;
     withConplay = false;
   };
 
-  pragha = libsForQt5.callPackage ../applications/audio/pragha { };
-
   rofi-emoji = (callPackage ../applications/misc/rofi-emoji { }).v3;
 
   rofi-rbw = python3Packages.callPackage ../applications/misc/rofi-rbw {
