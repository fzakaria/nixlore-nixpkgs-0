From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xournalpp: move to by-name/
Date: Sun, 07 Dec 2025 15:30:27 +0000
Message-ID: <468704.patch.a732d1503a93@nixpkgs.nixlore.dev>
In-Reply-To: <468704@nixpkgs.nixlore.dev>
References: <468704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468704/commits/a732d1503a93d655758d033cd6c893e3bfb9bde9
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/xournalpp/default.nix            | 91 -------------------
 pkgs/by-name/xo/xournalpp/package.nix         | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 91 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/applications/graphics/xournalpp/default.nix
 create mode 100644 pkgs/by-name/xo/xournalpp/package.nix

diff --git a/pkgs/applications/graphics/xournalpp/default.nix b/pkgs/applications/graphics/xournalpp/default.nix
deleted file mode 100644
index b622623ac59a..000000000000
--- a/pkgs/applications/graphics/xournalpp/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  cmake,
-  gettext,
-  wrapGAppsHook3,
-  pkg-config,
-
-  adwaita-icon-theme,
-  alsa-lib,
-  binutils,
-  glib,
-  gsettings-desktop-schemas,
-  gtk3,
-  gtksourceview4,
-  librsvg,
-  libsndfile,
-  libxml2,
-  libzip,
-  pcre,
-  poppler,
-  portaudio,
-  zlib,
-  # plugins
-  withLua ? true,
-  lua,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xournalpp";
-  version = "1.2.9";
-
-  src = fetchFromGitHub {
-    owner = "xournalpp";
-    repo = "xournalpp";
-    rev = "v${version}";
-    hash = "sha256-YrLGa/BeZX3UeHY+n8LDStRJhEZfPe4Xjx20KtYBPow=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/util/Stacktrace.cpp \
-      --replace-fail "addr2line" "${binutils}/bin/addr2line"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gettext
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-    ]
-    ++ [
-      glib
-      gsettings-desktop-schemas
-      gtk3
-      gtksourceview4
-      librsvg
-      libsndfile
-      libxml2
-      libzip
-      pcre
-      poppler
-      portaudio
-      zlib
-    ]
-    ++ lib.optional withLua lua;
-
-  buildFlags = [ "translations" ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share"
-    )
-  '';
-
-  meta = {
-    description = "Xournal++ is a handwriting Notetaking software with PDF annotation support";
-    homepage = "https://xournalpp.github.io/";
-    changelog = "https://github.com/xournalpp/xournalpp/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.unix;
-    mainProgram = "xournalpp";
-  };
-}
diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
new file mode 100644
index 000000000000..1dcae1afe32e
--- /dev/null
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  gettext,
+  wrapGAppsHook3,
+  pkg-config,
+
+  adwaita-icon-theme,
+  alsa-lib,
+  binutils,
+  glib,
+  gsettings-desktop-schemas,
+  gtk3,
+  gtksourceview4,
+  librsvg,
+  libsndfile,
+  libxml2,
+  libzip,
+  pcre,
+  poppler,
+  portaudio,
+  zlib,
+  # plugins
+  withLua ? true,
+  lua5_3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xournalpp";
+  version = "1.2.9";
+
+  src = fetchFromGitHub {
+    owner = "xournalpp";
+    repo = "xournalpp";
+    rev = "v${version}";
+    hash = "sha256-YrLGa/BeZX3UeHY+n8LDStRJhEZfPe4Xjx20KtYBPow=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/util/Stacktrace.cpp \
+      --replace-fail "addr2line" "${binutils}/bin/addr2line"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ [
+      glib
+      gsettings-desktop-schemas
+      gtk3
+      gtksourceview4
+      librsvg
+      libsndfile
+      libxml2
+      libzip
+      pcre
+      poppler
+      portaudio
+      zlib
+    ]
+    ++ lib.optional withLua lua5_3;
+
+  buildFlags = [ "translations" ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share"
+    )
+  '';
+
+  meta = {
+    description = "Xournal++ is a handwriting Notetaking software with PDF annotation support";
+    homepage = "https://xournalpp.github.io/";
+    changelog = "https://github.com/xournalpp/xournalpp/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
+    mainProgram = "xournalpp";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6b7e589cf8f..a06ddbcd78be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12596,10 +12596,6 @@ with pkgs;
           ;
       };
 
-  xournalpp = callPackage ../applications/graphics/xournalpp {
-    lua = lua5_3;
-  };
-
   xpdf = libsForQt5.callPackage ../applications/misc/xpdf { };
 
   xmobar = haskellPackages.xmobar.bin;
