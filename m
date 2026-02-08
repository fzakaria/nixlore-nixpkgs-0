From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/52] mate.pluma: move to top-level
Date: Sun, 08 Feb 2026 21:25:25 +0000
Message-ID: <488488.patch.07a822baba8b@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/07a822baba8b68da87cdd87a5757cb2d320941a0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/pluma/package.nix    | 89 ++++++++++++++++++++++++++++
 pkgs/desktops/mate/default.nix       |  2 +-
 pkgs/desktops/mate/pluma/default.nix | 89 ----------------------------
 3 files changed, 90 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/pl/pluma/package.nix
 delete mode 100644 pkgs/desktops/mate/pluma/default.nix

diff --git a/pkgs/by-name/pl/pluma/package.nix b/pkgs/by-name/pl/pluma/package.nix
new file mode 100644
index 000000000000..0bb30250b8ff
--- /dev/null
+++ b/pkgs/by-name/pl/pluma/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  perl,
+  itstool,
+  isocodes,
+  enchant,
+  gtk-doc,
+  libxml2,
+  mate-common,
+  python3,
+  gtksourceview4,
+  libpeas,
+  mate-desktop,
+  wrapGAppsHook3,
+  yelp-tools,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pluma";
+  version = "1.28.1";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "pluma";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-+3zY3A7JRc7utYMNiQBnsy0lZr1PuDSOtdP+iigNRDQ=";
+  };
+
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    gettext
+    isocodes
+    itstool
+    gtk-doc
+    mate-common # mate-common.m4 macros
+    perl
+    pkg-config
+    python3.pkgs.wrapPython
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    enchant
+    gtksourceview4
+    libpeas
+    libxml2
+    mate-desktop
+    python3
+  ];
+
+  enableParallelBuilding = true;
+
+  pythonPath = with python3.pkgs; [
+    pycairo
+  ];
+
+  postFixup = ''
+    buildPythonPath "''${pythonPath[*]}"
+    patchPythonScript $out/lib/pluma/plugins/snippets/Snippet.py
+  '';
+
+  passthru.updateScript = gitUpdater {
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Powerful text editor for the MATE desktop";
+    mainProgram = "pluma";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+      fdl11Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index b6de083d8ca6..ceb96c744687 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      pluma = callPackage ./pluma { };
       python-caja = callPackage ./python-caja { };
 
       # Caja and mate-panel are managed in NixOS module.
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-utils = lib.warnOnInstantiate "‘mate.mate-utils’ was moved to top-level. Please use ‘pkgs.mate-utils’ directly" pkgs.mate-utils; # Added on 2026-02-08
   mate-wayland-session = lib.warnOnInstantiate "‘mate.mate-wayland-session’ was moved to top-level. Please use ‘pkgs.mate-wayland-session’ directly" pkgs.mate-wayland-session; # Added on 2026-02-08
   mozo = lib.warnOnInstantiate "‘mate.mozo’ was moved to top-level. Please use ‘pkgs.mozo’ directly" pkgs.mozo; # Added on 2026-02-08
+  pluma = lib.warnOnInstantiate "‘mate.pluma’ was moved to top-level. Please use ‘pkgs.pluma’ directly" pkgs.pluma; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/pluma/default.nix b/pkgs/desktops/mate/pluma/default.nix
deleted file mode 100644
index 0bb30250b8ff..000000000000
--- a/pkgs/desktops/mate/pluma/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  perl,
-  itstool,
-  isocodes,
-  enchant,
-  gtk-doc,
-  libxml2,
-  mate-common,
-  python3,
-  gtksourceview4,
-  libpeas,
-  mate-desktop,
-  wrapGAppsHook3,
-  yelp-tools,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pluma";
-  version = "1.28.1";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "pluma";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-+3zY3A7JRc7utYMNiQBnsy0lZr1PuDSOtdP+iigNRDQ=";
-  };
-
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    gettext
-    isocodes
-    itstool
-    gtk-doc
-    mate-common # mate-common.m4 macros
-    perl
-    pkg-config
-    python3.pkgs.wrapPython
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    enchant
-    gtksourceview4
-    libpeas
-    libxml2
-    mate-desktop
-    python3
-  ];
-
-  enableParallelBuilding = true;
-
-  pythonPath = with python3.pkgs; [
-    pycairo
-  ];
-
-  postFixup = ''
-    buildPythonPath "''${pythonPath[*]}"
-    patchPythonScript $out/lib/pluma/plugins/snippets/Snippet.py
-  '';
-
-  passthru.updateScript = gitUpdater {
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Powerful text editor for the MATE desktop";
-    mainProgram = "pluma";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-      fdl11Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
