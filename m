From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/52] mate.marco: move to top-level
Date: Sun, 08 Feb 2026 21:24:56 +0000
Message-ID: <488488.patch.05f36948dd32@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/05f36948dd329d10c075a0cd639163fa03758293
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marco/package.nix    | 86 ++++++++++++++++++++++++++++
 pkgs/desktops/mate/default.nix       |  2 +-
 pkgs/desktops/mate/marco/default.nix | 86 ----------------------------
 3 files changed, 87 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/ma/marco/package.nix
 delete mode 100644 pkgs/desktops/mate/marco/default.nix

diff --git a/pkgs/by-name/ma/marco/package.nix b/pkgs/by-name/ma/marco/package.nix
new file mode 100644
index 000000000000..296c681f6282
--- /dev/null
+++ b/pkgs/by-name/ma/marco/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  mate-common,
+  pkg-config,
+  gettext,
+  itstool,
+  libxml2,
+  libcanberra-gtk3,
+  libgtop,
+  libxdamage,
+  libxpresent,
+  libxres,
+  libstartup_notification,
+  zenity,
+  glib,
+  gtk3,
+  mate-desktop,
+  mate-settings-daemon,
+  wrapGAppsHook3,
+  yelp-tools,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "marco";
+  version = "1.28.2";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "marco";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k45k49mPxy4vmDtCFHaqk0kwZ5wXVAaTj3kanK79n7I=";
+  };
+
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    pkg-config
+    gettext
+    itstool
+    libxml2 # xmllint
+    mate-common # mate-common.m4 macros
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    libcanberra-gtk3
+    libgtop
+    libxdamage
+    libxpresent
+    libxres
+    libstartup_notification
+    gtk3
+    zenity
+    mate-desktop
+    mate-settings-daemon
+  ];
+
+  postPatch = ''
+    substituteInPlace src/core/util.c \
+      --replace-fail 'argvl[i++] = "zenity"' 'argvl[i++] = "${lib.getExe zenity}"'
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+  env.ZENITY = lib.getExe zenity;
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "MATE default window manager";
+    homepage = "https://github.com/mate-desktop/marco";
+    license = [ lib.licenses.gpl2Plus ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 81da5e4fa019..2e7b6ba9804b 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      marco = callPackage ./marco { };
       mate-applets = callPackage ./mate-applets { };
       mate-backgrounds = callPackage ./mate-backgrounds { };
       mate-calc = callPackage ./mate-calc { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   libmatekbd = lib.warnOnInstantiate "‘mate.libmatekbd’ was moved to top-level. Please use ‘pkgs.libmatekbd’ directly" pkgs.libmatekbd; # Added on 2026-02-08
   libmatemixer = lib.warnOnInstantiate "‘mate.libmatemixer’ was moved to top-level. Please use ‘pkgs.libmatemixer’ directly" pkgs.libmatemixer; # Added on 2026-02-08
   libmateweather = lib.warnOnInstantiate "‘mate.libmateweather’ was moved to top-level. Please use ‘pkgs.libmateweather’ directly" pkgs.libmateweather; # Added on 2026-02-08
+  marco = lib.warnOnInstantiate "‘mate.marco’ was moved to top-level. Please use ‘pkgs.marco’ directly" pkgs.marco; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/marco/default.nix b/pkgs/desktops/mate/marco/default.nix
deleted file mode 100644
index 296c681f6282..000000000000
--- a/pkgs/desktops/mate/marco/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  mate-common,
-  pkg-config,
-  gettext,
-  itstool,
-  libxml2,
-  libcanberra-gtk3,
-  libgtop,
-  libxdamage,
-  libxpresent,
-  libxres,
-  libstartup_notification,
-  zenity,
-  glib,
-  gtk3,
-  mate-desktop,
-  mate-settings-daemon,
-  wrapGAppsHook3,
-  yelp-tools,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "marco";
-  version = "1.28.2";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "marco";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-k45k49mPxy4vmDtCFHaqk0kwZ5wXVAaTj3kanK79n7I=";
-  };
-
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    pkg-config
-    gettext
-    itstool
-    libxml2 # xmllint
-    mate-common # mate-common.m4 macros
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    libcanberra-gtk3
-    libgtop
-    libxdamage
-    libxpresent
-    libxres
-    libstartup_notification
-    gtk3
-    zenity
-    mate-desktop
-    mate-settings-daemon
-  ];
-
-  postPatch = ''
-    substituteInPlace src/core/util.c \
-      --replace-fail 'argvl[i++] = "zenity"' 'argvl[i++] = "${lib.getExe zenity}"'
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-  env.ZENITY = lib.getExe zenity;
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "MATE default window manager";
-    homepage = "https://github.com/mate-desktop/marco";
-    license = [ lib.licenses.gpl2Plus ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
