From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] libagar{,_test}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:27 +0000
Message-ID: <480855.patch.bb7a321e5af8@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/bb7a321e5af827118d306a51d39bebceb7dc69d8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libagar/package.nix           | 82 +++++++++++++++++++
 pkgs/by-name/li/libagar_test/package.nix      | 50 +++++++++++
 .../development/libraries/libagar/default.nix | 82 -------------------
 .../libraries/libagar/libagar_test.nix        | 50 -----------
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 132 insertions(+), 135 deletions(-)
 create mode 100644 pkgs/by-name/li/libagar/package.nix
 create mode 100644 pkgs/by-name/li/libagar_test/package.nix
 delete mode 100644 pkgs/development/libraries/libagar/default.nix
 delete mode 100644 pkgs/development/libraries/libagar/libagar_test.nix

diff --git a/pkgs/by-name/li/libagar/package.nix b/pkgs/by-name/li/libagar/package.nix
new file mode 100644
index 000000000000..990d06a0e75d
--- /dev/null
+++ b/pkgs/by-name/li/libagar/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libtool,
+  perl,
+  bsdbuild,
+  gettext,
+  mandoc,
+  libpng,
+  libjpeg,
+  libXinerama,
+  freetype,
+  SDL,
+  libGL,
+  libsndfile,
+  portaudio,
+  libmysqlclient,
+  fontconfig,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libagar";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "http://stable.hypertriton.com/agar/agar-${finalAttrs.version}.tar.gz";
+    sha256 = "001wcqk5z67qg0raw9zlwmv62drxiwqykvsbk10q2mrc6knjsd42";
+  };
+
+  preConfigure = ''
+    substituteInPlace configure.in \
+      --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
+    cat configure.in | ${bsdbuild}/bin/mkconfigure > configure
+  '';
+
+  configureFlags = [
+    "--with-libtool=${libtool}/bin/libtool"
+    "--enable-nls=yes"
+    "--with-gettext=${gettext}"
+    "--with-jpeg=${libjpeg.dev}"
+    "--with-gl=${libGL}"
+    "--with-mysql=${libmysqlclient}"
+    "--with-manpages=yes"
+  ];
+
+  outputs = [
+    "out"
+    "devdoc"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libtool
+    gettext
+  ];
+
+  buildInputs = [
+    bsdbuild
+    perl
+    libXinerama
+    SDL
+    libGL
+    libmysqlclient
+    mandoc
+    freetype.dev
+    libpng
+    libjpeg.dev
+    fontconfig
+    portaudio
+    libsndfile
+  ];
+
+  meta = {
+    description = "Cross-platform GUI toolkit";
+    homepage = "http://libagar.org/index.html";
+    license = with lib.licenses; bsd3;
+    maintainers = with lib.maintainers; [ ramkromberg ];
+    platforms = with lib.platforms; linux;
+  };
+})
diff --git a/pkgs/by-name/li/libagar_test/package.nix b/pkgs/by-name/li/libagar_test/package.nix
new file mode 100644
index 000000000000..32b3628cf6eb
--- /dev/null
+++ b/pkgs/by-name/li/libagar_test/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  bsdbuild,
+  libagar,
+  perl,
+  libjpeg,
+  libpng,
+  openssl,
+}:
+
+stdenv.mkDerivation {
+  pname = "libagar-test";
+  inherit (libagar) version src;
+
+  sourceRoot = "agar-${libagar.version}/tests";
+
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: textdlg.o:(.bss+0x0): multiple definition of `someString';
+  #     configsettings.o:(.bss+0x0): first defined here
+  # TODO: the workaround can be removed once nixpkgs updates to 1.6.0.
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  preConfigure = ''
+    substituteInPlace configure.in \
+      --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
+    cat configure.in | ${bsdbuild}/bin/mkconfigure > configure
+  '';
+
+  configureFlags = [ "--with-agar=${libagar}" ];
+
+  buildInputs = [
+    perl
+    bsdbuild
+    libagar
+    libjpeg
+    libpng
+    openssl
+  ];
+
+  meta = {
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = "Tests for libagar";
+    mainProgram = "agartest";
+    homepage = "http://libagar.org/index.html";
+    license = with lib.licenses; bsd3;
+    maintainers = with lib.maintainers; [ ramkromberg ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
deleted file mode 100644
index 990d06a0e75d..000000000000
--- a/pkgs/development/libraries/libagar/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libtool,
-  perl,
-  bsdbuild,
-  gettext,
-  mandoc,
-  libpng,
-  libjpeg,
-  libXinerama,
-  freetype,
-  SDL,
-  libGL,
-  libsndfile,
-  portaudio,
-  libmysqlclient,
-  fontconfig,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libagar";
-  version = "1.5.0";
-
-  src = fetchurl {
-    url = "http://stable.hypertriton.com/agar/agar-${finalAttrs.version}.tar.gz";
-    sha256 = "001wcqk5z67qg0raw9zlwmv62drxiwqykvsbk10q2mrc6knjsd42";
-  };
-
-  preConfigure = ''
-    substituteInPlace configure.in \
-      --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
-    cat configure.in | ${bsdbuild}/bin/mkconfigure > configure
-  '';
-
-  configureFlags = [
-    "--with-libtool=${libtool}/bin/libtool"
-    "--enable-nls=yes"
-    "--with-gettext=${gettext}"
-    "--with-jpeg=${libjpeg.dev}"
-    "--with-gl=${libGL}"
-    "--with-mysql=${libmysqlclient}"
-    "--with-manpages=yes"
-  ];
-
-  outputs = [
-    "out"
-    "devdoc"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    libtool
-    gettext
-  ];
-
-  buildInputs = [
-    bsdbuild
-    perl
-    libXinerama
-    SDL
-    libGL
-    libmysqlclient
-    mandoc
-    freetype.dev
-    libpng
-    libjpeg.dev
-    fontconfig
-    portaudio
-    libsndfile
-  ];
-
-  meta = {
-    description = "Cross-platform GUI toolkit";
-    homepage = "http://libagar.org/index.html";
-    license = with lib.licenses; bsd3;
-    maintainers = with lib.maintainers; [ ramkromberg ];
-    platforms = with lib.platforms; linux;
-  };
-})
diff --git a/pkgs/development/libraries/libagar/libagar_test.nix b/pkgs/development/libraries/libagar/libagar_test.nix
deleted file mode 100644
index 32b3628cf6eb..000000000000
--- a/pkgs/development/libraries/libagar/libagar_test.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  bsdbuild,
-  libagar,
-  perl,
-  libjpeg,
-  libpng,
-  openssl,
-}:
-
-stdenv.mkDerivation {
-  pname = "libagar-test";
-  inherit (libagar) version src;
-
-  sourceRoot = "agar-${libagar.version}/tests";
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: textdlg.o:(.bss+0x0): multiple definition of `someString';
-  #     configsettings.o:(.bss+0x0): first defined here
-  # TODO: the workaround can be removed once nixpkgs updates to 1.6.0.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  preConfigure = ''
-    substituteInPlace configure.in \
-      --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
-    cat configure.in | ${bsdbuild}/bin/mkconfigure > configure
-  '';
-
-  configureFlags = [ "--with-agar=${libagar}" ];
-
-  buildInputs = [
-    perl
-    bsdbuild
-    libagar
-    libjpeg
-    libpng
-    openssl
-  ];
-
-  meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "Tests for libagar";
-    mainProgram = "agartest";
-    homepage = "http://libagar.org/index.html";
-    license = with lib.licenses; bsd3;
-    maintainers = with lib.maintainers; [ ramkromberg ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1069222a6157..d4ff0f2b6fc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7126,9 +7126,6 @@ with pkgs;
 
   lcms = lcms2;
 
-  libagar = callPackage ../development/libraries/libagar { };
-  libagar_test = callPackage ../development/libraries/libagar/libagar_test.nix { };
-
   libao = callPackage ../development/libraries/libao {
     usePulseAudio = config.pulseaudio or (lib.meta.availableOn stdenv.hostPlatform libpulseaudio);
   };
