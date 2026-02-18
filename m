From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jwm: migrate to by-name
Date: Wed, 18 Feb 2026 19:53:27 +0000
Message-ID: <491851.patch.bb6133febc3a@nixpkgs.nixlore.dev>
In-Reply-To: <491851@nixpkgs.nixlore.dev>
References: <491851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491851/commits/bb6133febc3a5404651d6c71fd72f060390e6310
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/jwm/default.nix           | 89 -------------------
 pkgs/by-name/jw/jwm/package.nix               | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 89 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/jwm/default.nix
 create mode 100644 pkgs/by-name/jw/jwm/package.nix

diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
deleted file mode 100644
index e1c9c32e4e30..000000000000
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  expat,
-  fontconfig,
-  freetype,
-  gettext,
-  libx11,
-  libxau,
-  libxdmcp,
-  libxext,
-  libxft,
-  libxinerama,
-  libxmu,
-  libxpm,
-  libjpeg,
-  libpng,
-  librsvg,
-  pango,
-  pkg-config,
-  which,
-  libxrender,
-  xorgproto,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "jwm";
-  version = "2.4.6";
-
-  src = fetchFromGitHub {
-    owner = "joewing";
-    repo = "jwm";
-    rev = "v${version}";
-    hash = "sha256-odGqHdm8xnjEcXmpKMy51HEhbjcROLL3hRSdlbmTr2g=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    gettext
-    pkg-config
-    which
-  ];
-
-  buildInputs = [
-    expat
-    fontconfig
-    freetype
-    libx11
-    libxau
-    libxdmcp
-    libxext
-    libxft
-    libxinerama
-    libxmu
-    libxpm
-    libjpeg
-    libpng
-    librsvg
-    pango
-    libxrender
-    xorgproto
-  ];
-
-  postPatch = ''
-    sed -i '/AM_ICONV/i AC_CONFIG_MACRO_DIRS([m4])' configure.ac
-  '';
-
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = {
-    homepage = "http://joewing.net/projects/jwm/";
-    description = "Joe's Window Manager is a light-weight X11 window manager";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.romildo ];
-    mainProgram = "jwm";
-  };
-}
diff --git a/pkgs/by-name/jw/jwm/package.nix b/pkgs/by-name/jw/jwm/package.nix
new file mode 100644
index 000000000000..e1c9c32e4e30
--- /dev/null
+++ b/pkgs/by-name/jw/jwm/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  expat,
+  fontconfig,
+  freetype,
+  gettext,
+  libx11,
+  libxau,
+  libxdmcp,
+  libxext,
+  libxft,
+  libxinerama,
+  libxmu,
+  libxpm,
+  libjpeg,
+  libpng,
+  librsvg,
+  pango,
+  pkg-config,
+  which,
+  libxrender,
+  xorgproto,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jwm";
+  version = "2.4.6";
+
+  src = fetchFromGitHub {
+    owner = "joewing";
+    repo = "jwm";
+    rev = "v${version}";
+    hash = "sha256-odGqHdm8xnjEcXmpKMy51HEhbjcROLL3hRSdlbmTr2g=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    gettext
+    pkg-config
+    which
+  ];
+
+  buildInputs = [
+    expat
+    fontconfig
+    freetype
+    libx11
+    libxau
+    libxdmcp
+    libxext
+    libxft
+    libxinerama
+    libxmu
+    libxpm
+    libjpeg
+    libpng
+    librsvg
+    pango
+    libxrender
+    xorgproto
+  ];
+
+  postPatch = ''
+    sed -i '/AM_ICONV/i AC_CONFIG_MACRO_DIRS([m4])' configure.ac
+  '';
+
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    homepage = "http://joewing.net/projects/jwm/";
+    description = "Joe's Window Manager is a light-weight X11 window manager";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.romildo ];
+    mainProgram = "jwm";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a5b07f5deb6..d09e92d78167 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9772,8 +9772,6 @@ with pkgs;
 
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
-  jwm = callPackage ../applications/window-managers/jwm { };
-
   jwm-settings-manager = callPackage ../applications/window-managers/jwm/jwm-settings-manager.nix { };
 
   inherit (callPackage ../applications/networking/cluster/k3s { })
