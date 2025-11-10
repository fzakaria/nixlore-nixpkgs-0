From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidwar: migrate to by-name
Date: Mon, 10 Nov 2025 19:00:43 +0000
Message-ID: <460429.patch.050b8ae0cc93@nixpkgs.nixlore.dev>
In-Reply-To: <460429@nixpkgs.nixlore.dev>
References: <460429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460429/commits/050b8ae0cc930913aef83288b847d3cdae3dd1a3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquidwar/package.nix  | 93 ++++++++++++++++++++++++++
 pkgs/by-name/li/liquidwar5/package.nix | 36 ++++++++++
 pkgs/games/liquidwar/5.nix             | 36 ----------
 pkgs/games/liquidwar/default.nix       | 93 --------------------------
 pkgs/top-level/all-packages.nix        |  6 --
 5 files changed, 129 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/by-name/li/liquidwar/package.nix
 create mode 100644 pkgs/by-name/li/liquidwar5/package.nix
 delete mode 100644 pkgs/games/liquidwar/5.nix
 delete mode 100644 pkgs/games/liquidwar/default.nix

diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix
new file mode 100644
index 000000000000..05f7349bf995
--- /dev/null
+++ b/pkgs/by-name/li/liquidwar/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  xorgproto,
+  libX11,
+  libXrender,
+  gmp,
+  libjpeg,
+  libpng,
+  expat,
+  gettext,
+  perl,
+  guile_2_0,
+  SDL,
+  SDL_image,
+  SDL_mixer,
+  SDL_ttf,
+  curl,
+  sqlite,
+  libtool,
+  readline,
+  libogg,
+  libvorbis,
+  libcaca,
+  csound,
+  cunit,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liquidwar6";
+  version = "0.6.3902";
+
+  src = fetchurl {
+    url = "mirror://gnu/liquidwar6/${pname}-${version}.tar.gz";
+    sha256 = "1976nnl83d8wspjhb5d5ivdvdxgb8lp34wp54jal60z4zad581fn";
+  };
+
+  buildInputs = [
+    xorgproto
+    libX11
+    gmp
+    guile_2_0
+    libjpeg
+    libpng
+    expat
+    gettext
+    perl
+    SDL
+    SDL_image
+    SDL_mixer
+    SDL_ttf
+    curl
+    sqlite
+    libogg
+    libvorbis
+    csound
+    libXrender
+    libcaca
+    cunit
+    libtool
+    readline
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  hardeningDisable = [ "format" ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
+      # Needed with GCC 12 but problematic with some old GCCs
+      "-Wno-error=address"
+      "-Wno-error=use-after-free"
+    ]
+    ++ [
+      "-Wno-error=deprecated-declarations"
+      # Avoid GL_GLEXT_VERSION double definition
+      " -DNO_SDL_GLEXT"
+    ]
+  );
+
+  # To avoid problems finding SDL_types.h.
+  configureFlags = [ "CFLAGS=-I${lib.getDev SDL}/include/SDL" ];
+
+  meta = {
+    description = "Quick tactics game";
+    homepage = "https://www.gnu.org/software/liquidwar6/";
+    maintainers = [ lib.maintainers.raskin ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/li/liquidwar5/package.nix b/pkgs/by-name/li/liquidwar5/package.nix
new file mode 100644
index 000000000000..a39d316d767a
--- /dev/null
+++ b/pkgs/by-name/li/liquidwar5/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  allegro,
+}:
+stdenv.mkDerivation rec {
+  version = "5.6.6";
+  pname = "liquidwar5";
+  src = fetchurl {
+    url = "http://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
+    sha256 = "sha256-JF2AZuzDiCm9EQ8AiQ6230TgmMgML7yJpG80BFqsQ/c=";
+  };
+
+  buildInputs = [ allegro ];
+
+  configureFlags = lib.optional stdenv.hostPlatform.isx86_64 "--disable-asm";
+
+  hardeningDisable = [ "format" ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Workaround build failure on -fno-common toolchains like upstream
+    # gcc-10. Otherwise build fails as:
+    #   ld: random.o:(.bss+0x0): multiple definition of `LW_RANDOM_ON'; game.o:(.bss+0x4): first defined here
+    "-fcommon"
+
+    "-lm"
+  ];
+
+  meta = {
+    description = "Classic version of a quick tactics game LiquidWar";
+    maintainers = [ lib.maintainers.raskin ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/liquidwar/5.nix b/pkgs/games/liquidwar/5.nix
deleted file mode 100644
index a39d316d767a..000000000000
--- a/pkgs/games/liquidwar/5.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  allegro,
-}:
-stdenv.mkDerivation rec {
-  version = "5.6.6";
-  pname = "liquidwar5";
-  src = fetchurl {
-    url = "http://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
-    sha256 = "sha256-JF2AZuzDiCm9EQ8AiQ6230TgmMgML7yJpG80BFqsQ/c=";
-  };
-
-  buildInputs = [ allegro ];
-
-  configureFlags = lib.optional stdenv.hostPlatform.isx86_64 "--disable-asm";
-
-  hardeningDisable = [ "format" ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Workaround build failure on -fno-common toolchains like upstream
-    # gcc-10. Otherwise build fails as:
-    #   ld: random.o:(.bss+0x0): multiple definition of `LW_RANDOM_ON'; game.o:(.bss+0x4): first defined here
-    "-fcommon"
-
-    "-lm"
-  ];
-
-  meta = {
-    description = "Classic version of a quick tactics game LiquidWar";
-    maintainers = [ lib.maintainers.raskin ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/games/liquidwar/default.nix b/pkgs/games/liquidwar/default.nix
deleted file mode 100644
index 0ac6905c9f34..000000000000
--- a/pkgs/games/liquidwar/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  xorgproto,
-  libX11,
-  libXrender,
-  gmp,
-  libjpeg,
-  libpng,
-  expat,
-  gettext,
-  perl,
-  guile,
-  SDL,
-  SDL_image,
-  SDL_mixer,
-  SDL_ttf,
-  curl,
-  sqlite,
-  libtool,
-  readline,
-  libogg,
-  libvorbis,
-  libcaca,
-  csound,
-  cunit,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "liquidwar6";
-  version = "0.6.3902";
-
-  src = fetchurl {
-    url = "mirror://gnu/liquidwar6/${pname}-${version}.tar.gz";
-    sha256 = "1976nnl83d8wspjhb5d5ivdvdxgb8lp34wp54jal60z4zad581fn";
-  };
-
-  buildInputs = [
-    xorgproto
-    libX11
-    gmp
-    guile
-    libjpeg
-    libpng
-    expat
-    gettext
-    perl
-    SDL
-    SDL_image
-    SDL_mixer
-    SDL_ttf
-    curl
-    sqlite
-    libogg
-    libvorbis
-    csound
-    libXrender
-    libcaca
-    cunit
-    libtool
-    readline
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  hardeningDisable = [ "format" ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
-      # Needed with GCC 12 but problematic with some old GCCs
-      "-Wno-error=address"
-      "-Wno-error=use-after-free"
-    ]
-    ++ [
-      "-Wno-error=deprecated-declarations"
-      # Avoid GL_GLEXT_VERSION double definition
-      " -DNO_SDL_GLEXT"
-    ]
-  );
-
-  # To avoid problems finding SDL_types.h.
-  configureFlags = [ "CFLAGS=-I${lib.getDev SDL}/include/SDL" ];
-
-  meta = {
-    description = "Quick tactics game";
-    homepage = "https://www.gnu.org/software/liquidwar6/";
-    maintainers = [ lib.maintainers.raskin ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e641a167e423..813a81211a8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12682,12 +12682,6 @@ with pkgs;
     pythonSupport = true;
   };
 
-  liquidwar = callPackage ../games/liquidwar {
-    guile = guile_2_0;
-  };
-
-  liquidwar5 = callPackage ../games/liquidwar/5.nix { };
-
   mindustry-wayland = callPackage ../by-name/mi/mindustry/package.nix {
     enableWayland = true;
   };
