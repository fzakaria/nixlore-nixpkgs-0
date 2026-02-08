From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] gimagereader{,-qt}: rename from gImageReader{,-qt}
Date: Sun, 08 Feb 2026 11:06:37 +0000
Message-ID: <488280.patch.4a74d1507a21@nixpkgs.nixlore.dev>
In-Reply-To: <488280@nixpkgs.nixlore.dev>
References: <488280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488280/commits/4a74d1507a2163aca1939c5661a02948cc8ab2ea
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/gi/gImageReader/package.nix | 110 -----------------------
 pkgs/by-name/gi/gimagereader/package.nix | 110 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |   2 +
 pkgs/top-level/all-packages.nix          |   2 +-
 4 files changed, 113 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gImageReader/package.nix
 create mode 100644 pkgs/by-name/gi/gimagereader/package.nix

diff --git a/pkgs/by-name/gi/gImageReader/package.nix b/pkgs/by-name/gi/gImageReader/package.nix
deleted file mode 100644
index 18a4d612e395..000000000000
--- a/pkgs/by-name/gi/gImageReader/package.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libuuid,
-  sane-backends,
-  podofo_0_10,
-  libjpeg,
-  djvulibre,
-  libxmlxx3,
-  libzip,
-  tesseract,
-  intltool,
-  poppler,
-  json-glib,
-  ninja,
-  python3,
-  doxygen,
-  enchant,
-
-  # Gtk deps
-  # upstream gImagereader supports Qt too
-  gobject-introspection,
-  wrapGAppsHook3,
-  gtkmm3,
-  gtksourceview3,
-  gtksourceviewmm,
-  gtkspell3,
-  gtkspellmm,
-  cairomm,
-  kdePackages,
-  qt6Packages,
-  withQt6 ? false,
-  wrapQtAppsHook ? null,
-}:
-
-let
-  pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
-in
-stdenv.mkDerivation rec {
-  pname = "gImageReader";
-  version = "5aff249fdc119caa1464af9405259799b4f69d8b";
-
-  src = fetchFromGitHub {
-    owner = "manisandro";
-    repo = "gImageReader";
-    rev = "${version}";
-    sha256 = "sha256-xS63iGY1yf0NEnGuss0sme1vSYd2L3sOUd/g8yyPn1k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    intltool
-    pkg-config
-    pythonEnv
-    enchant
-    gobject-introspection
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals withQt6 [ qt6Packages.wrapQtAppsHook ];
-
-  buildInputs = [
-    libxmlxx3
-    libzip
-    libuuid
-    sane-backends
-    podofo_0_10
-    libjpeg
-    djvulibre
-    tesseract
-    poppler
-    doxygen
-    cairomm
-    gtkmm3
-    gtksourceview3
-    gtksourceviewmm
-    gtkspell3
-    gtkspellmm
-    json-glib
-  ]
-  ++ lib.optionals withQt6 (
-    with qt6Packages;
-    [
-      kdePackages.poppler
-      qtbase
-      qtspell
-      qttools
-      quazip
-    ]
-  );
-
-  # interface type can be where <type> is either gtk, qt6
-  cmakeFlags = [
-    "-DINTERFACE_TYPE=gtk"
-  ]
-  ++ lib.optionals withQt6 [ "-DINTERFACE_TYPE=qt6 -DQT_VER=6" ];
-
-  meta = {
-    description = "Simple Gtk/Qt front-end to tesseract-ocr";
-    mainProgram = if withQt6 then "gImageReader-qt6" else "gImageReader";
-    homepage = "https://github.com/manisandro/gImageReader";
-    changelog = "https://github.com/manisandro/gImageReader/blob/${version}/NEWS";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ teto ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
new file mode 100644
index 000000000000..e93e55f97806
--- /dev/null
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libuuid,
+  sane-backends,
+  podofo_0_10,
+  libjpeg,
+  djvulibre,
+  libxmlxx3,
+  libzip,
+  tesseract,
+  intltool,
+  poppler,
+  json-glib,
+  ninja,
+  python3,
+  doxygen,
+  enchant,
+
+  # Gtk deps
+  # upstream gImagereader supports Qt too
+  gobject-introspection,
+  wrapGAppsHook3,
+  gtkmm3,
+  gtksourceview3,
+  gtksourceviewmm,
+  gtkspell3,
+  gtkspellmm,
+  cairomm,
+  kdePackages,
+  qt6Packages,
+  withQt6 ? false,
+  wrapQtAppsHook ? null,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
+in
+stdenv.mkDerivation rec {
+  pname = "gimagereader";
+  version = "5aff249fdc119caa1464af9405259799b4f69d8b";
+
+  src = fetchFromGitHub {
+    owner = "manisandro";
+    repo = "gImageReader";
+    rev = "${version}";
+    sha256 = "sha256-xS63iGY1yf0NEnGuss0sme1vSYd2L3sOUd/g8yyPn1k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    intltool
+    pkg-config
+    pythonEnv
+    enchant
+    gobject-introspection
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals withQt6 [ qt6Packages.wrapQtAppsHook ];
+
+  buildInputs = [
+    libxmlxx3
+    libzip
+    libuuid
+    sane-backends
+    podofo_0_10
+    libjpeg
+    djvulibre
+    tesseract
+    poppler
+    doxygen
+    cairomm
+    gtkmm3
+    gtksourceview3
+    gtksourceviewmm
+    gtkspell3
+    gtkspellmm
+    json-glib
+  ]
+  ++ lib.optionals withQt6 (
+    with qt6Packages;
+    [
+      kdePackages.poppler
+      qtbase
+      qtspell
+      qttools
+      quazip
+    ]
+  );
+
+  # interface type can be where <type> is either gtk, qt6
+  cmakeFlags = [
+    "-DINTERFACE_TYPE=gtk"
+  ]
+  ++ lib.optionals withQt6 [ "-DINTERFACE_TYPE=qt6 -DQT_VER=6" ];
+
+  meta = {
+    description = "Simple Gtk/Qt front-end to tesseract-ocr";
+    mainProgram = if withQt6 then "gImageReader-qt6" else "gImageReader";
+    homepage = "https://github.com/manisandro/gImageReader";
+    changelog = "https://github.com/manisandro/gImageReader/blob/${version}/NEWS";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ teto ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cd396f264b02..1b9dfb2f548b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -787,6 +787,8 @@ mapAliases {
   gg = throw "'gg' has been renamed to/replaced by 'go-graft'"; # Converted to throw 2025-10-27
   ggobi = throw "'ggobi' has been removed from Nixpkgs, as it is unmaintained and broken"; # Added 2025-05-18
   gh-copilot = throw "'gh-copilot' has been removed since it has been deprecated and archived upstream. Consider using 'github-copilot-cli' instead"; # Added 2026-01-20
+  gImageReader = gimagereader; # Added 2026-02-08
+  gImageReader-qt = gimagereader-qt; # Added 2026-02-08
   gimp3 = gimp; # Added 2025-10-03
   gimp3-with-plugins = gimp-with-plugins; # Added 2025-10-03
   gimp3Plugins = gimpPlugins; # Added 2025-10-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98fba4800126..6cb78e748e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9829,7 +9829,7 @@ with pkgs;
   geany = callPackage ../applications/editors/geany { };
   geany-with-vte = callPackage ../applications/editors/geany/with-vte.nix { };
 
-  gImageReader-qt = qt6Packages.callPackage ../by-name/gi/gImageReader/package.nix {
+  gimagereader-qt = qt6Packages.callPackage ../by-name/gi/gimagereader/package.nix {
     withQt6 = true;
   };
 
