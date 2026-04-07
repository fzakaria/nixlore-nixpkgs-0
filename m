From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxi-tools: migrate to by-name
Date: Tue, 07 Apr 2026 21:44:12 +0000
Message-ID: <507741.patch.68cb60a9f614@nixpkgs.nixlore.dev>
In-Reply-To: <507741@nixpkgs.nixlore.dev>
References: <507741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507741/commits/68cb60a9f61411ba78b7b48471af79e361f6aa63
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxi-tools-gui: migrate to by-name
---
 pkgs/by-name/lx/lxi-tools-gui/package.nix   |  7 ++
 pkgs/by-name/lx/lxi-tools/package.nix       | 81 +++++++++++++++++++++
 pkgs/tools/networking/lxi-tools/default.nix | 81 ---------------------
 pkgs/top-level/all-packages.nix             |  3 -
 4 files changed, 88 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxi-tools-gui/package.nix
 create mode 100644 pkgs/by-name/lx/lxi-tools/package.nix
 delete mode 100644 pkgs/tools/networking/lxi-tools/default.nix

diff --git a/pkgs/by-name/lx/lxi-tools-gui/package.nix b/pkgs/by-name/lx/lxi-tools-gui/package.nix
new file mode 100644
index 000000000000..bc664e768e58
--- /dev/null
+++ b/pkgs/by-name/lx/lxi-tools-gui/package.nix
@@ -0,0 +1,7 @@
+{
+  lxi-tools,
+}:
+
+lxi-tools.override {
+  withGui = true;
+}
diff --git a/pkgs/by-name/lx/lxi-tools/package.nix b/pkgs/by-name/lx/lxi-tools/package.nix
new file mode 100644
index 000000000000..100d34c13075
--- /dev/null
+++ b/pkgs/by-name/lx/lxi-tools/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  cmake,
+  pkg-config,
+  liblxi,
+  readline,
+  lua,
+  bash-completion,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  gtksourceview5,
+  libadwaita,
+  json-glib,
+  desktop-file-utils,
+  appstream-glib,
+  gsettings-desktop-schemas,
+  withGui ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lxi-tools";
+  version = "2.8";
+
+  src = fetchFromGitHub {
+    owner = "lxi-tools";
+    repo = "lxi-tools";
+    rev = "v${version}";
+    sha256 = "sha256-lmWZpKI3TXwF76LDFfZcOGUtPeBmBu+0Lu/3eCMMb3Y=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkg-config
+  ]
+  ++ lib.optional withGui wrapGAppsHook4;
+
+  buildInputs = [
+    liblxi
+    readline
+    lua
+    bash-completion
+  ]
+  ++ lib.optionals withGui [
+    glib
+    gtk4
+    gtksourceview5
+    libadwaita
+    json-glib
+    desktop-file-utils
+    appstream-glib
+    gsettings-desktop-schemas
+  ];
+
+  postUnpack = "sed -i '/meson.add_install.*$/d' source/meson.build";
+
+  mesonFlags = lib.optional (!withGui) "-Dgui=false";
+
+  postInstall = lib.optionalString withGui "glib-compile-schemas $out/share/glib-2.0/schemas";
+
+  meta = {
+    description = "Tool for communicating with LXI compatible instruments";
+    longDescription = ''
+      lxi-tools is a collection of open source software tools
+      that enables control of LXI compatible instruments such
+      as modern oscilloscopes, power supplies,
+      spectrum analyzers etc.
+    '';
+    homepage = "https://lxi-tools.github.io/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.vq ];
+    mainProgram = "lxi";
+  };
+}
diff --git a/pkgs/tools/networking/lxi-tools/default.nix b/pkgs/tools/networking/lxi-tools/default.nix
deleted file mode 100644
index 100d34c13075..000000000000
--- a/pkgs/tools/networking/lxi-tools/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  cmake,
-  pkg-config,
-  liblxi,
-  readline,
-  lua,
-  bash-completion,
-  wrapGAppsHook4,
-  glib,
-  gtk4,
-  gtksourceview5,
-  libadwaita,
-  json-glib,
-  desktop-file-utils,
-  appstream-glib,
-  gsettings-desktop-schemas,
-  withGui ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lxi-tools";
-  version = "2.8";
-
-  src = fetchFromGitHub {
-    owner = "lxi-tools";
-    repo = "lxi-tools";
-    rev = "v${version}";
-    sha256 = "sha256-lmWZpKI3TXwF76LDFfZcOGUtPeBmBu+0Lu/3eCMMb3Y=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    cmake
-    pkg-config
-  ]
-  ++ lib.optional withGui wrapGAppsHook4;
-
-  buildInputs = [
-    liblxi
-    readline
-    lua
-    bash-completion
-  ]
-  ++ lib.optionals withGui [
-    glib
-    gtk4
-    gtksourceview5
-    libadwaita
-    json-glib
-    desktop-file-utils
-    appstream-glib
-    gsettings-desktop-schemas
-  ];
-
-  postUnpack = "sed -i '/meson.add_install.*$/d' source/meson.build";
-
-  mesonFlags = lib.optional (!withGui) "-Dgui=false";
-
-  postInstall = lib.optionalString withGui "glib-compile-schemas $out/share/glib-2.0/schemas";
-
-  meta = {
-    description = "Tool for communicating with LXI compatible instruments";
-    longDescription = ''
-      lxi-tools is a collection of open source software tools
-      that enables control of LXI compatible instruments such
-      as modern oscilloscopes, power supplies,
-      spectrum analyzers etc.
-    '';
-    homepage = "https://lxi-tools.github.io/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.vq ];
-    mainProgram = "lxi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8423e7c1b0f7..9d8f2470cbb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9996,9 +9996,6 @@ with pkgs;
 
   luddite = with python3Packages; toPythonApplication luddite;
 
-  lxi-tools = callPackage ../tools/networking/lxi-tools { };
-  lxi-tools-gui = callPackage ../tools/networking/lxi-tools { withGui = true; };
-
   lyx = libsForQt5.callPackage ../applications/misc/lyx { };
 
   magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
