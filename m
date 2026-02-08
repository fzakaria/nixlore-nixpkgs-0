From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/52] mate.mate-settings-daemon{,-wrapped}: move to top-level
Date: Sun, 08 Feb 2026 21:25:31 +0000
Message-ID: <488488.patch.969736214f61@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/969736214f6120c406b760fa1ec7ee1801a7751f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mate-settings-daemon-wrapped/package.nix  | 44 ++++++++++
 .../ma/mate-settings-daemon/package.nix       | 85 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  5 +-
 .../mate/mate-settings-daemon/default.nix     | 85 -------------------
 .../mate/mate-settings-daemon/wrapped.nix     | 44 ----------
 5 files changed, 131 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-settings-daemon-wrapped/package.nix
 create mode 100644 pkgs/by-name/ma/mate-settings-daemon/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-settings-daemon/default.nix
 delete mode 100644 pkgs/desktops/mate/mate-settings-daemon/wrapped.nix

diff --git a/pkgs/by-name/ma/mate-settings-daemon-wrapped/package.nix b/pkgs/by-name/ma/mate-settings-daemon-wrapped/package.nix
new file mode 100644
index 000000000000..097f429460c2
--- /dev/null
+++ b/pkgs/by-name/ma/mate-settings-daemon-wrapped/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  mate,
+  glib,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation {
+  pname = "${mate.mate-settings-daemon.pname}-wrapped";
+  inherit (mate.mate-settings-daemon) version outputs;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    mate.mate-control-center
+  ];
+
+  dontWrapGApps = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/etc/xdg/autostart
+    cp ${mate.mate-settings-daemon}/etc/xdg/autostart/mate-settings-daemon.desktop $out/etc/xdg/autostart
+
+    mkdir -p $out/share/man
+    cp -r ${mate.mate-settings-daemon.man}/share/man/* $out/share/man/
+  '';
+
+  postFixup = ''
+    mkdir -p $out/libexec
+    makeWrapper ${mate.mate-settings-daemon}/libexec/mate-settings-daemon $out/libexec/mate-settings-daemon \
+      "''${gappsWrapperArgs[@]}"
+    substituteInPlace $out/etc/xdg/autostart/mate-settings-daemon.desktop \
+      --replace-fail "${mate.mate-settings-daemon}/libexec/mate-settings-daemon" "$out/libexec/mate-settings-daemon"
+  '';
+
+  meta = mate.mate-settings-daemon.meta // {
+    priority = -10;
+  };
+}
diff --git a/pkgs/by-name/ma/mate-settings-daemon/package.nix b/pkgs/by-name/ma/mate-settings-daemon/package.nix
new file mode 100644
index 000000000000..d7083fc8ab21
--- /dev/null
+++ b/pkgs/by-name/ma/mate-settings-daemon/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  glib,
+  libxklavier,
+  libcanberra-gtk3,
+  libnotify,
+  libmatekbd,
+  libmatemixer,
+  nss,
+  polkit,
+  dconf,
+  gtk3,
+  mate-desktop,
+  pulseaudioSupport ? stdenv.config.pulseaudio or true,
+  libpulseaudio,
+  wrapGAppsHook3,
+  gitUpdater,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-settings-daemon";
+  version = "1.28.0";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-settings-daemon-${finalAttrs.version}.tar.xz";
+    sha256 = "TtfNraqkyZ7//AKCuEEXA7t24HLEHEtXmJ+MW0BhGjo=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    wrapGAppsHook3
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    libxklavier
+    libcanberra-gtk3
+    libnotify
+    libmatekbd
+    libmatemixer
+    nss
+    polkit
+    gtk3
+    dconf
+    mate-desktop
+  ]
+  ++ lib.optional pulseaudioSupport libpulseaudio;
+
+  configureFlags = lib.optional pulseaudioSupport "--enable-pulse";
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-settings-daemon";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "MATE settings daemon";
+    homepage = "https://github.com/mate-desktop/mate-settings-daemon";
+    license = with lib.licenses; [
+      gpl2Plus
+      gpl3Plus
+      lgpl2Plus
+      mit
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 7501da0d515a..7448637f8cf5 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -21,9 +21,6 @@ let
           url = if url == null then "https://git.mate-desktop.org/${pname}" else url;
         };
 
-      mate-settings-daemon = callPackage ./mate-settings-daemon { };
-      mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
-
       # Caja and mate-panel are managed in NixOS module.
       basePackages = [
         libmatekbd
@@ -127,4 +124,6 @@ lib.makeScope pkgs.newScope packages
   caja-with-extensions = lib.warnOnInstantiate "‘mate.caja-with-extensions’ was moved to top-level. Please use ‘pkgs.caja-with-extensions’ directly" pkgs.caja-with-extensions; # Added on 2026-02-08
   mate-panel = lib.warnOnInstantiate "‘mate.mate-panel’ was moved to top-level. Please use ‘pkgs.mate-panel’ directly" pkgs.mate-panel; # Added on 2026-02-08
   mate-panel-with-applets = lib.warnOnInstantiate "‘mate.mate-panel-with-applets’ was moved to top-level. Please use ‘pkgs.mate-panel-with-applets’ directly" pkgs.mate-panel-with-applets; # Added on 2026-02-08
+  mate-settings-daemon = lib.warnOnInstantiate "‘mate.mate-settings-daemon’ was moved to top-level. Please use ‘pkgs.mate-settings-daemon’ directly" pkgs.mate-settings-daemon; # Added on 2026-02-08
+  mate-settings-daemon-wrapped = lib.warnOnInstantiate "‘mate.mate-settings-daemon-wrapped’ was moved to top-level. Please use ‘pkgs.mate-settings-daemon-wrapped’ directly" pkgs.mate-settings-daemon-wrapped; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-settings-daemon/default.nix b/pkgs/desktops/mate/mate-settings-daemon/default.nix
deleted file mode 100644
index d7083fc8ab21..000000000000
--- a/pkgs/desktops/mate/mate-settings-daemon/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  glib,
-  libxklavier,
-  libcanberra-gtk3,
-  libnotify,
-  libmatekbd,
-  libmatemixer,
-  nss,
-  polkit,
-  dconf,
-  gtk3,
-  mate-desktop,
-  pulseaudioSupport ? stdenv.config.pulseaudio or true,
-  libpulseaudio,
-  wrapGAppsHook3,
-  gitUpdater,
-  udevCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-settings-daemon";
-  version = "1.28.0";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-settings-daemon-${finalAttrs.version}.tar.xz";
-    sha256 = "TtfNraqkyZ7//AKCuEEXA7t24HLEHEtXmJ+MW0BhGjo=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    wrapGAppsHook3
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    libxklavier
-    libcanberra-gtk3
-    libnotify
-    libmatekbd
-    libmatemixer
-    nss
-    polkit
-    gtk3
-    dconf
-    mate-desktop
-  ]
-  ++ lib.optional pulseaudioSupport libpulseaudio;
-
-  configureFlags = lib.optional pulseaudioSupport "--enable-pulse";
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  enableParallelBuilding = true;
-
-  doInstallCheck = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-settings-daemon";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "MATE settings daemon";
-    homepage = "https://github.com/mate-desktop/mate-settings-daemon";
-    license = with lib.licenses; [
-      gpl2Plus
-      gpl3Plus
-      lgpl2Plus
-      mit
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
diff --git a/pkgs/desktops/mate/mate-settings-daemon/wrapped.nix b/pkgs/desktops/mate/mate-settings-daemon/wrapped.nix
deleted file mode 100644
index 097f429460c2..000000000000
--- a/pkgs/desktops/mate/mate-settings-daemon/wrapped.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  stdenv,
-  mate,
-  glib,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation {
-  pname = "${mate.mate-settings-daemon.pname}-wrapped";
-  inherit (mate.mate-settings-daemon) version outputs;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    mate.mate-control-center
-  ];
-
-  dontWrapGApps = true;
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/etc/xdg/autostart
-    cp ${mate.mate-settings-daemon}/etc/xdg/autostart/mate-settings-daemon.desktop $out/etc/xdg/autostart
-
-    mkdir -p $out/share/man
-    cp -r ${mate.mate-settings-daemon.man}/share/man/* $out/share/man/
-  '';
-
-  postFixup = ''
-    mkdir -p $out/libexec
-    makeWrapper ${mate.mate-settings-daemon}/libexec/mate-settings-daemon $out/libexec/mate-settings-daemon \
-      "''${gappsWrapperArgs[@]}"
-    substituteInPlace $out/etc/xdg/autostart/mate-settings-daemon.desktop \
-      --replace-fail "${mate.mate-settings-daemon}/libexec/mate-settings-daemon" "$out/libexec/mate-settings-daemon"
-  '';
-
-  meta = mate.mate-settings-daemon.meta // {
-    priority = -10;
-  };
-}
