From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/52] mate.mate-terminal: move to top-level
Date: Sun, 08 Feb 2026 21:25:17 +0000
Message-ID: <488488.patch.8756eb280a7d@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/8756eb280a7d0b744d1dfbcf1166dc7e4a832083
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-terminal/package.nix    | 61 ++++++++++++++++++++
 pkgs/desktops/mate/default.nix               |  2 +-
 pkgs/desktops/mate/mate-terminal/default.nix | 61 --------------------
 3 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-terminal/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-terminal/default.nix

diff --git a/pkgs/by-name/ma/mate-terminal/package.nix b/pkgs/by-name/ma/mate-terminal/package.nix
new file mode 100644
index 000000000000..050cefb0b611
--- /dev/null
+++ b/pkgs/by-name/ma/mate-terminal/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  libxml2,
+  mate-desktop,
+  dconf,
+  vte,
+  pcre2,
+  wrapGAppsHook3,
+  gitUpdater,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-terminal";
+  version = "1.28.1";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-terminal-${finalAttrs.version}.tar.xz";
+    sha256 = "8TXrGp4q4ieY7LLcGRT9tM/XdOa7ZcAVK+N8xslGnpI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    itstool
+    pkg-config
+    libxml2 # xmllint
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dconf
+    mate-desktop
+    pcre2
+    vte
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-terminal";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  passthru.tests.test = nixosTests.terminal-emulators.mate-terminal;
+
+  meta = {
+    description = "MATE desktop terminal emulator";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index cf3da48776f9..156ab7ca2cf4 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-terminal = callPackage ./mate-terminal { };
       mate-themes = callPackage ./mate-themes { };
       mate-tweak = callPackage ./mate-tweak { };
       mate-user-guide = callPackage ./mate-user-guide { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-sensors-applet = lib.warnOnInstantiate "‘mate.mate-sensors-applet’ was moved to top-level. Please use ‘pkgs.mate-sensors-applet’ directly" pkgs.mate-sensors-applet; # Added on 2026-02-08
   mate-session-manager = lib.warnOnInstantiate "‘mate.mate-session-manager’ was moved to top-level. Please use ‘pkgs.mate-session-manager’ directly" pkgs.mate-session-manager; # Added on 2026-02-08
   mate-system-monitor = lib.warnOnInstantiate "‘mate.mate-system-monitor’ was moved to top-level. Please use ‘pkgs.mate-system-monitor’ directly" pkgs.mate-system-monitor; # Added on 2026-02-08
+  mate-terminal = lib.warnOnInstantiate "‘mate.mate-terminal’ was moved to top-level. Please use ‘pkgs.mate-terminal’ directly" pkgs.mate-terminal; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-terminal/default.nix b/pkgs/desktops/mate/mate-terminal/default.nix
deleted file mode 100644
index 050cefb0b611..000000000000
--- a/pkgs/desktops/mate/mate-terminal/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  libxml2,
-  mate-desktop,
-  dconf,
-  vte,
-  pcre2,
-  wrapGAppsHook3,
-  gitUpdater,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-terminal";
-  version = "1.28.1";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-terminal-${finalAttrs.version}.tar.xz";
-    sha256 = "8TXrGp4q4ieY7LLcGRT9tM/XdOa7ZcAVK+N8xslGnpI=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    itstool
-    pkg-config
-    libxml2 # xmllint
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dconf
-    mate-desktop
-    pcre2
-    vte
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-terminal";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  passthru.tests.test = nixosTests.terminal-emulators.mate-terminal;
-
-  meta = {
-    description = "MATE desktop terminal emulator";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
