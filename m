From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/52] mate.libmatemixer: move to top-level
Date: Sun, 08 Feb 2026 21:24:54 +0000
Message-ID: <488488.patch.1a941f2d3880@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/1a941f2d388083257c6a669037c97abaa72b85f0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmatemixer/package.nix    | 60 +++++++++++++++++++++
 pkgs/desktops/mate/default.nix              |  2 +-
 pkgs/desktops/mate/libmatemixer/default.nix | 60 ---------------------
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/li/libmatemixer/package.nix
 delete mode 100644 pkgs/desktops/mate/libmatemixer/default.nix

diff --git a/pkgs/by-name/li/libmatemixer/package.nix b/pkgs/by-name/li/libmatemixer/package.nix
new file mode 100644
index 000000000000..b0484fb9ed54
--- /dev/null
+++ b/pkgs/by-name/li/libmatemixer/package.nix
@@ -0,0 +1,60 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  glib,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  udev,
+  pulseaudioSupport ? config.pulseaudio or true,
+  libpulseaudio,
+  ossSupport ? false,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmatemixer";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/libmatemixer-${finalAttrs.version}.tar.xz";
+    sha256 = "XXO5Ijl/YGiOPJUw61MrzkbDDiYtsbU1L6MsQNhwoMc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    glib
+  ]
+  ++ lib.optionals alsaSupport [
+    alsa-lib
+    udev
+  ]
+  ++ lib.optionals pulseaudioSupport [
+    libpulseaudio
+  ];
+
+  configureFlags = lib.optional ossSupport "--enable-oss";
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/libmatemixer";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Mixer library for MATE";
+    homepage = "https://github.com/mate-desktop/libmatemixer";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index b895c64c1992..dccb5ce79ae0 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      libmatemixer = callPackage ./libmatemixer { };
       libmateweather = callPackage ./libmateweather { };
       marco = callPackage ./marco { };
       mate-applets = callPackage ./mate-applets { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   engrampa = lib.warnOnInstantiate "‘mate.engrampa’ was moved to top-level. Please use ‘pkgs.engrampa’ directly" pkgs.engrampa; # Added on 2026-02-08
   eom = lib.warnOnInstantiate "‘mate.eom’ was moved to top-level. Please use ‘pkgs.eom’ directly" pkgs.eom; # Added on 2026-02-08
   libmatekbd = lib.warnOnInstantiate "‘mate.libmatekbd’ was moved to top-level. Please use ‘pkgs.libmatekbd’ directly" pkgs.libmatekbd; # Added on 2026-02-08
+  libmatemixer = lib.warnOnInstantiate "‘mate.libmatemixer’ was moved to top-level. Please use ‘pkgs.libmatemixer’ directly" pkgs.libmatemixer; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/libmatemixer/default.nix b/pkgs/desktops/mate/libmatemixer/default.nix
deleted file mode 100644
index b0484fb9ed54..000000000000
--- a/pkgs/desktops/mate/libmatemixer/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  glib,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  udev,
-  pulseaudioSupport ? config.pulseaudio or true,
-  libpulseaudio,
-  ossSupport ? false,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libmatemixer";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/libmatemixer-${finalAttrs.version}.tar.xz";
-    sha256 = "XXO5Ijl/YGiOPJUw61MrzkbDDiYtsbU1L6MsQNhwoMc=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-  ];
-
-  buildInputs = [
-    glib
-  ]
-  ++ lib.optionals alsaSupport [
-    alsa-lib
-    udev
-  ]
-  ++ lib.optionals pulseaudioSupport [
-    libpulseaudio
-  ];
-
-  configureFlags = lib.optional ossSupport "--enable-oss";
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/libmatemixer";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Mixer library for MATE";
-    homepage = "https://github.com/mate-desktop/libmatemixer";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-})
