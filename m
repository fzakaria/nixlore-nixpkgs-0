From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] liquidwar{,5}: migrate to pkgs/by-name
Date: Wed, 22 Oct 2025 00:52:29 +0000
Message-ID: <454406.patch.cc2c9ea7b447@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406/commits/cc2c9ea7b447f6b258458fa1954bc800cca56370
X-GitHub-Login: pyrox0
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
index 000000000000..cd9a787f0d53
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
+  meta = with lib; {
+    description = "Quick tactics game";
+    homepage = "https://www.gnu.org/software/liquidwar6/";
+    maintainers = [ maintainers.raskin ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/li/liquidwar5/package.nix b/pkgs/by-name/li/liquidwar5/package.nix
new file mode 100644
index 000000000000..1d49a6cef6e7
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
+  version = "5.6.5";
+  pname = "liquidwar5";
+  src = fetchurl {
+    url = "http://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
+    sha256 = "2tCqhN1BbK0FVCHtm0DfOe+ueNPfdZwFg8ZMVPfy/18=";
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
+  meta = with lib; {
+    description = "Classic version of a quick tactics game LiquidWar";
+    maintainers = [ maintainers.raskin ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/games/liquidwar/5.nix b/pkgs/games/liquidwar/5.nix
deleted file mode 100644
index 1d49a6cef6e7..000000000000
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
-  version = "5.6.5";
-  pname = "liquidwar5";
-  src = fetchurl {
-    url = "http://www.ufoot.org/download/liquidwar/v5/${version}/liquidwar-${version}.tar.gz";
-    sha256 = "2tCqhN1BbK0FVCHtm0DfOe+ueNPfdZwFg8ZMVPfy/18=";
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
-  meta = with lib; {
-    description = "Classic version of a quick tactics game LiquidWar";
-    maintainers = [ maintainers.raskin ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/games/liquidwar/default.nix b/pkgs/games/liquidwar/default.nix
deleted file mode 100644
index c974c71ecd50..000000000000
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
-  meta = with lib; {
-    description = "Quick tactics game";
-    homepage = "https://www.gnu.org/software/liquidwar6/";
-    maintainers = [ maintainers.raskin ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42ae434c7aad..1a58e74d6413 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13369,12 +13369,6 @@ with pkgs;
 
   legendary-gl = python3Packages.callPackage ../games/legendary-gl { };
 
-  liquidwar = callPackage ../games/liquidwar {
-    guile = guile_2_0;
-  };
-
-  liquidwar5 = callPackage ../games/liquidwar/5.nix { };
-
   mindustry-wayland = callPackage ../by-name/mi/mindustry/package.nix {
     enableWayland = true;
   };
