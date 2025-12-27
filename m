From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/40] xfce.thunar{,-unwrapped}: move to top-level
Date: Sat, 27 Dec 2025 02:31:12 +0000
Message-ID: <474484.patch.0b7c31132b77@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/0b7c31132b777e3c6702327784f8d84c2c797182
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunar-unwrapped/package.nix | 112 +++++++++++++++++++
 pkgs/by-name/th/thunar/package.nix           |  62 ++++++++++
 pkgs/desktops/xfce/core/thunar/default.nix   | 112 -------------------
 pkgs/desktops/xfce/core/thunar/wrapper.nix   |  62 ----------
 pkgs/desktops/xfce/default.nix               |   6 +-
 5 files changed, 176 insertions(+), 178 deletions(-)
 create mode 100644 pkgs/by-name/th/thunar-unwrapped/package.nix
 create mode 100644 pkgs/by-name/th/thunar/package.nix
 delete mode 100644 pkgs/desktops/xfce/core/thunar/default.nix
 delete mode 100644 pkgs/desktops/xfce/core/thunar/wrapper.nix

diff --git a/pkgs/by-name/th/thunar-unwrapped/package.nix b/pkgs/by-name/th/thunar-unwrapped/package.nix
new file mode 100644
index 000000000000..f52ce309c469
--- /dev/null
+++ b/pkgs/by-name/th/thunar-unwrapped/package.nix
@@ -0,0 +1,112 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  docbook_xsl,
+  gettext,
+  xfce4-exo,
+  gdk-pixbuf,
+  gtk3,
+  libexif,
+  libgudev,
+  libnotify,
+  libX11,
+  libxfce4ui,
+  libxfce4util,
+  libxslt,
+  pcre2,
+  pkg-config,
+  xfce4-dev-tools,
+  xfce4-panel,
+  xfconf,
+  wrapGAppsHook3,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thunar";
+  version = "4.20.6";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "thunar";
+    tag = "thunar-${finalAttrs.version}";
+    hash = "sha256-Ll1mJEkkxYGASWQ2z7GRiubNjggqeHXzgGSXQK+10qs=";
+  };
+
+  nativeBuildInputs = [
+    docbook_xsl
+    gettext
+    libxslt
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    xfce4-exo
+    gdk-pixbuf
+    gtk3
+    libX11
+    libexif # image properties page
+    libgudev
+    libnotify
+    libxfce4ui
+    libxfce4util
+    pcre2 # search & replace renamer
+    xfce4-panel # trash panel applet plugin
+    xfconf
+  ];
+
+  configureFlags = [
+    "--enable-maintainer-mode"
+    "--with-custom-thunarx-dirs-enabled"
+  ];
+
+  enableParallelBuilding = true;
+
+  # the desktop file … is in an insecure location»
+  # which pops up when invoking desktop files that are
+  # symlinks to the /nix/store
+  #
+  # this error was added by this commit:
+  # https://github.com/xfce-mirror/thunar/commit/1ec8ff89ec5a3314fcd6a57f1475654ddecc9875
+  postPatch = ''
+    sed -i -e 's|thunar_dialogs_show_insecure_program (parent, _(".*"), file, exec)|1|' thunar/thunar-file.c
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # https://github.com/NixOS/nixpkgs/issues/329688
+      --prefix PATH : ${lib.makeBinPath [ xfce4-exo ]}
+    )
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "thunar-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Xfce file manager";
+    homepage = "https://gitlab.xfce.org/xfce/thunar";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "thunar";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/by-name/th/thunar/package.nix b/pkgs/by-name/th/thunar/package.nix
new file mode 100644
index 000000000000..79d1b236af28
--- /dev/null
+++ b/pkgs/by-name/th/thunar/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  thunar-unwrapped,
+  thunarPlugins ? [ ],
+}:
+
+let
+  thunar = thunar-unwrapped;
+in
+
+if thunarPlugins == [ ] then
+  thunar
+
+else
+  symlinkJoin {
+    name = "thunar-with-plugins-${thunar.version}";
+
+    paths = [ thunar ] ++ thunarPlugins;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postBuild = ''
+      wrapProgram "$out/bin/thunar" \
+        --set "THUNARX_DIRS" "$out/lib/thunarx-3"
+
+      wrapProgram "$out/bin/thunar-settings" \
+        --set "THUNARX_DIRS" "$out/lib/thunarx-3"
+
+      # NOTE: we need to remove the folder symlink itself and create
+      # a new folder before trying to substitute any file below.
+      rm -f "$out/lib/systemd/user"
+      mkdir -p "$out/lib/systemd/user"
+
+      # point to wrapped binary in all service files
+      for file in "lib/systemd/user/thunar.service" \
+        "share/dbus-1/services/org.xfce.FileManager.service" \
+        "share/dbus-1/services/org.xfce.Thunar.FileManager1.service" \
+        "share/dbus-1/services/org.xfce.Thunar.service"
+      do
+        rm -f "$out/$file"
+        substitute "${thunar}/$file" "$out/$file" \
+          --replace "${thunar}" "$out"
+      done
+    '';
+
+    meta = {
+      inherit (thunar.meta)
+        homepage
+        license
+        platforms
+        teams
+        ;
+
+      description =
+        thunar.meta.description
+        +
+          lib.optionalString (0 != lib.length thunarPlugins)
+            " (with plugins: ${lib.concatStringsSep ", " (map (x: x.name) thunarPlugins)})";
+    };
+  }
diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
deleted file mode 100644
index f52ce309c469..000000000000
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  docbook_xsl,
-  gettext,
-  xfce4-exo,
-  gdk-pixbuf,
-  gtk3,
-  libexif,
-  libgudev,
-  libnotify,
-  libX11,
-  libxfce4ui,
-  libxfce4util,
-  libxslt,
-  pcre2,
-  pkg-config,
-  xfce4-dev-tools,
-  xfce4-panel,
-  xfconf,
-  wrapGAppsHook3,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thunar";
-  version = "4.20.6";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "thunar";
-    tag = "thunar-${finalAttrs.version}";
-    hash = "sha256-Ll1mJEkkxYGASWQ2z7GRiubNjggqeHXzgGSXQK+10qs=";
-  };
-
-  nativeBuildInputs = [
-    docbook_xsl
-    gettext
-    libxslt
-    pkg-config
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    xfce4-exo
-    gdk-pixbuf
-    gtk3
-    libX11
-    libexif # image properties page
-    libgudev
-    libnotify
-    libxfce4ui
-    libxfce4util
-    pcre2 # search & replace renamer
-    xfce4-panel # trash panel applet plugin
-    xfconf
-  ];
-
-  configureFlags = [
-    "--enable-maintainer-mode"
-    "--with-custom-thunarx-dirs-enabled"
-  ];
-
-  enableParallelBuilding = true;
-
-  # the desktop file … is in an insecure location»
-  # which pops up when invoking desktop files that are
-  # symlinks to the /nix/store
-  #
-  # this error was added by this commit:
-  # https://github.com/xfce-mirror/thunar/commit/1ec8ff89ec5a3314fcd6a57f1475654ddecc9875
-  postPatch = ''
-    sed -i -e 's|thunar_dialogs_show_insecure_program (parent, _(".*"), file, exec)|1|' thunar/thunar-file.c
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # https://github.com/NixOS/nixpkgs/issues/329688
-      --prefix PATH : ${lib.makeBinPath [ xfce4-exo ]}
-    )
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "thunar-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Xfce file manager";
-    homepage = "https://gitlab.xfce.org/xfce/thunar";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "thunar";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/core/thunar/wrapper.nix b/pkgs/desktops/xfce/core/thunar/wrapper.nix
deleted file mode 100644
index 79d1b236af28..000000000000
--- a/pkgs/desktops/xfce/core/thunar/wrapper.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  makeWrapper,
-  symlinkJoin,
-  thunar-unwrapped,
-  thunarPlugins ? [ ],
-}:
-
-let
-  thunar = thunar-unwrapped;
-in
-
-if thunarPlugins == [ ] then
-  thunar
-
-else
-  symlinkJoin {
-    name = "thunar-with-plugins-${thunar.version}";
-
-    paths = [ thunar ] ++ thunarPlugins;
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    postBuild = ''
-      wrapProgram "$out/bin/thunar" \
-        --set "THUNARX_DIRS" "$out/lib/thunarx-3"
-
-      wrapProgram "$out/bin/thunar-settings" \
-        --set "THUNARX_DIRS" "$out/lib/thunarx-3"
-
-      # NOTE: we need to remove the folder symlink itself and create
-      # a new folder before trying to substitute any file below.
-      rm -f "$out/lib/systemd/user"
-      mkdir -p "$out/lib/systemd/user"
-
-      # point to wrapped binary in all service files
-      for file in "lib/systemd/user/thunar.service" \
-        "share/dbus-1/services/org.xfce.FileManager.service" \
-        "share/dbus-1/services/org.xfce.Thunar.FileManager1.service" \
-        "share/dbus-1/services/org.xfce.Thunar.service"
-      do
-        rm -f "$out/$file"
-        substitute "${thunar}/$file" "$out/$file" \
-          --replace "${thunar}" "$out"
-      done
-    '';
-
-    meta = {
-      inherit (thunar.meta)
-        homepage
-        license
-        platforms
-        teams
-        ;
-
-      description =
-        thunar.meta.description
-        +
-          lib.optionalString (0 != lib.length thunarPlugins)
-            " (with plugins: ${lib.concatStringsSep ", " (map (x: x.name) thunarPlugins)})";
-    };
-  }
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 0db4340eed19..70b78358ebf2 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,10 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      thunar-unwrapped = callPackage ./core/thunar { };
-
-      thunar = callPackage ./core/thunar/wrapper.nix { };
-
       thunar-volman = callPackage ./core/thunar-volman { };
 
       thunar-archive-plugin = callPackage ./thunar-plugins/archive { };
@@ -116,6 +112,8 @@ makeScopeWithSplicing' {
   xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
   xfce4-panel = lib.warnOnInstantiate "‘xfce.xfce4-panel’ was moved to top-level. Please use ‘pkgs.xfce4-panel’ directly" pkgs.xfce4-panel; # Added on 2025-12-23
   xfconf = lib.warnOnInstantiate "‘xfce.xfconf’ was moved to top-level. Please use ‘pkgs.xfconf’ directly" pkgs.xfconf; # Added on 2025-12-23
+  thunar = lib.warnOnInstantiate "‘xfce.thunar’ was moved to top-level. Please use ‘pkgs.thunar’ directly" pkgs.thunar; # Added on 2025-12-26
+  thunar-unwrapped = lib.warnOnInstantiate "‘xfce.thunar-unwrapped’ was moved to top-level. Please use ‘pkgs.thunar-unwrapped’ directly" pkgs.thunar-unwrapped; # Added on 2025-12-26
 
   xfce4-alsa-plugin = lib.warnOnInstantiate "‘xfce.xfce4-alsa-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-alsa-plugin’ directly" pkgs.xfce4-alsa-plugin; # Added on 2025-12-19
   xfce4-battery-plugin = lib.warnOnInstantiate "‘xfce.xfce4-battery-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-battery-plugin’ directly" pkgs.xfce4-battery-plugin; # Added on 2025-12-19
