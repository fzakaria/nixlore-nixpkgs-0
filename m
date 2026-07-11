From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins: move to by-name/
Date: Sat, 11 Jul 2026 23:35:02 +0000
Message-ID: <540904.patch.89275103d406@nixpkgs.nixlore.dev>
In-Reply-To: <540904@nixpkgs.nixlore.dev>
References: <540904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540904/commits/89275103d4069302d7e1f2653def0c67a44231c5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/deadbeef/plugins/headerbar-gtk3.nix | 52 ------------------
 .../audio/deadbeef/plugins/lyricbar.nix       | 40 --------------
 .../audio/deadbeef/plugins/mpris2.nix         | 39 --------------
 .../deadbeef/plugins/musical-spectrum.nix     | 50 -----------------
 .../deadbeef/plugins/playlist-manager.nix     | 51 ------------------
 .../audio/deadbeef/plugins/statusnotifier.nix | 51 ------------------
 .../audio/deadbeef/plugins/vgmstream.nix      | 53 -------------------
 .../deadbeef/plugins/waveform-seekbar.nix     | 47 ----------------
 pkgs/by-name/de/deadbeefPlugins/package.nix   |  9 ++++
 .../plugins/headerbar-gtk3.nix                | 52 ++++++++++++++++++
 .../de/deadbeefPlugins/plugins/lyricbar.nix   | 40 ++++++++++++++
 .../de/deadbeefPlugins/plugins/mpris2.nix     | 39 ++++++++++++++
 .../plugins/musical-spectrum.nix              | 50 +++++++++++++++++
 .../plugins/playlist-manager.nix              | 51 ++++++++++++++++++
 .../plugins/statusnotifier.nix                | 51 ++++++++++++++++++
 .../de/deadbeefPlugins/plugins/vgmstream.nix  | 53 +++++++++++++++++++
 .../plugins/waveform-seekbar.nix              | 47 ++++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 ----
 18 files changed, 392 insertions(+), 394 deletions(-)
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/mpris2.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
 delete mode 100644 pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/package.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/headerbar-gtk3.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/lyricbar.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/mpris2.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/musical-spectrum.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/playlist-manager.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/statusnotifier.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/vgmstream.nix
 create mode 100644 pkgs/by-name/de/deadbeefPlugins/plugins/waveform-seekbar.nix

diff --git a/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix b/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix
deleted file mode 100644
index e3b474a345a4..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  libxml2,
-  deadbeef,
-  glib,
-  gtk3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "deadbeef-headerbar-gtk3-plugin";
-  version = "1.2";
-
-  src = fetchFromGitHub {
-    owner = "saivert";
-    repo = "ddb_misc_headerbar_GTK3";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    pkg-config
-    libxml2
-  ];
-  buildInputs = [
-    deadbeef
-    glib
-    gtk3
-  ];
-
-  # Choose correct installation path
-  # https://github.com/saivert/ddb_misc_headerbar_GTK3/commit/50ff75f76aa9d40761e352311670a894bfcd5cf6#r30319680
-  makeFlags = [ "pkglibdir=$(out)/lib/deadbeef" ];
-
-  preConfigure = "./autogen.sh";
-
-  meta = {
-    description = "Plug-in that adds GTK 3 header bar to the DeaDBeeF music player";
-    homepage = "https://github.com/saivert/ddb_misc_headerbar_GTK3";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.jtojnar ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
deleted file mode 100644
index 8c2e9b34f650..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  deadbeef,
-  gtkmm3,
-  libxmlxx3,
-}:
-
-stdenv.mkDerivation {
-  pname = "deadbeef-lyricbar-plugin";
-  version = "unstable-2019-01-29";
-
-  src = fetchFromGitHub {
-    owner = "C0rn3j";
-    repo = "deadbeef-lyricbar";
-    rev = "8f99b92ef827c451c43fc7dff38ae4f15c355e8e";
-    sha256 = "108hx5530f4xm8p9m2bk79nq7jkhcj39ad3vmxb2y6h6l2zv5kwl";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    deadbeef
-    gtkmm3
-    libxmlxx3
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
-
-  buildFlags = [ "gtk3" ];
-
-  meta = {
-    description = "Plugin for DeaDBeeF audio player that fetches and shows the song’s lyrics";
-    homepage = "https://github.com/C0rn3j/deadbeef-lyricbar";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jtojnar ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/deadbeef/plugins/mpris2.nix b/pkgs/applications/audio/deadbeef/plugins/mpris2.nix
deleted file mode 100644
index 21aceffb970f..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/mpris2.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  deadbeef,
-  autoreconfHook,
-  pkg-config,
-  glib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "deadbeef-mpris2-plugin";
-  version = "1.16";
-
-  src = fetchFromGitHub {
-    owner = "DeaDBeeF-Player";
-    repo = "deadbeef-mpris2-plugin";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-f6iHgwLdzQJJEquyuUQGWFfOfpjH/Hxh9IqQ5HkYrog=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    deadbeef
-    glib
-  ];
-
-  meta = {
-    description = "MPRISv2 plugin for the DeaDBeeF music player";
-    homepage = "https://github.com/DeaDBeeF-Player/deadbeef-mpris2-plugin/";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
deleted file mode 100644
index 4a25d26d7068..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  deadbeef,
-  fetchFromGitHub,
-  fftw,
-  glib,
-  gtk3,
-  lib,
-  pkg-config,
-  stdenv,
-}:
-
-stdenv.mkDerivation {
-  pname = "deadbeef-musical-spectrum-plugin";
-  version = "unstable-2020-07-01";
-
-  src = fetchFromGitHub {
-    owner = "cboxdoerfer";
-    repo = "ddb_musical_spectrum";
-    rev = "a97fd4e1168509911ab43ba32d815b5489000a06";
-    sha256 = "0p33wyqi27y0q1mvjv5nn6l3vvqlg6b8yd6k2l07bax670bl0q3g";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    deadbeef
-    fftw
-    glib
-    gtk3
-  ];
-  makeFlags = [ "gtk3" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/deadbeef
-    install -v -c -m 644 gtk3/ddb_vis_musical_spectrum_GTK3.so $out/lib/deadbeef/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Musical spectrum plugin for the DeaDBeeF music player";
-    homepage = "https://github.com/cboxdoerfer/ddb_musical_spectrum";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.ddelabru ];
-  };
-}
diff --git a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix b/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
deleted file mode 100644
index 23e5d09955e6..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  deadbeef,
-  gtk3,
-}:
-
-stdenv.mkDerivation {
-  pname = "deadbeef-playlist-manager-plugin";
-  version = "unstable-2021-05-02";
-
-  src = fetchFromGitHub {
-    owner = "kpcee";
-    repo = "deadbeef-playlist-manager";
-    rev = "b1393022b2d9ea0a19b845420146e0fc56cd9c0a";
-    sha256 = "sha256-dsKthlQ0EuX4VhO8K9VTyX3zN8ytzDUbSi/xSMB4xRw=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    deadbeef
-    gtk3
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/deadbeef/
-    cp *.so $out/lib/deadbeef/
-
-    runHook postInstall
-  '';
-
-  buildFlags = [
-    "CFLAGS=-I${deadbeef}/include/deadbeef"
-    "gtk3"
-  ];
-
-  meta = {
-    description = "Removes duplicate and vanished files from the current playlist";
-    homepage = "https://github.com/kpcee/deadbeef-playlist-manager";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.cmm ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
deleted file mode 100644
index 3f7479882c59..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  deadbeef,
-  gtk3,
-  perl,
-  libdbusmenu,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "deadbeef-statusnotifier-plugin";
-  version = "1.7";
-
-  src = fetchFromGitHub {
-    owner = "vovochka404";
-    repo = "deadbeef-statusnotifier-plugin";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pDiQn+iHSTNWTO01j/fbEq3P374TMmnUiC5/Jn2hwBI=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    deadbeef
-    gtk3
-    libdbusmenu
-  ];
-
-  buildFlags = [ "gtk3" ];
-
-  postPatch = ''
-    substituteInPlace tools/glib-mkenums \
-      --replace /usr/bin/perl "${perl}/bin/perl"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib/deadbeef
-    cp build/sni_gtk3.so $out/lib/deadbeef
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "DeaDBeeF StatusNotifier Plugin";
-    homepage = "https://github.com/vovochka404/deadbeef-statusnotifier-plugin";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.kurnevsky ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix b/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
deleted file mode 100644
index 98669ee1c13d..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/vgmstream.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  deadbeef,
-  vgmstream,
-  mpg123,
-  libvorbis,
-  ffmpeg,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "deadbeef-vgmstream-plugin";
-  version = "2026-06-22";
-
-  src = fetchFromGitHub {
-    owner = "jchv";
-    repo = "deadbeef-vgmstream";
-    rev = finalAttrs.version;
-    hash = "sha256-pX6uhrLgJ2sWwm2tR45YuYbICrP8fKgOD/TXV79bHn4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    deadbeef
-    mpg123
-    libvorbis
-    ffmpeg.dev
-  ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [ "DEADBEEF_ROOT=${deadbeef}" ];
-  installFlags = [ "DEADBEEF_ROOT=$(out)" ];
-
-  postUnpack = ''
-    rm -rf $sourceRoot/vgmstream
-    cp --no-preserve=mode,ownership -LR ${vgmstream.src} $sourceRoot/vgmstream
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Streaming video game music decoder plugin for the DeaDBeeF music player";
-    homepage = "https://github.com/jchv/deadbeef-vgmstream";
-    license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.jchw ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix b/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
deleted file mode 100644
index 487a17425917..000000000000
--- a/pkgs/applications/audio/deadbeef/plugins/waveform-seekbar.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  deadbeef,
-  pkg-config,
-  gtk3,
-  sqlite,
-}:
-
-stdenv.mkDerivation {
-  pname = "deadbeef-waveform-seekbar-plugin";
-  version = "0-unstable-2024-11-13";
-
-  # using a fork because original throws a compilation error
-  src = fetchFromGitHub {
-    owner = "Jbsco";
-    repo = "ddb_waveform_seekbar";
-    rev = "2e5ea867a77e37698524d22f41fc59ffae16e63d";
-    hash = "sha256-m6lBF+Yq1gah6kjb9VvIsjVg1i++08JPLzcLLMt+8J8=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    deadbeef
-    gtk3
-    sqlite
-  ];
-  makeFlags = [ "gtk3" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/deadbeef/
-    install -v -c -m 644 gtk3/ddb_misc_waveform_GTK3.so $out/lib/deadbeef/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Waveform Seekbar plugin for DeaDBeeF audio player";
-    homepage = "https://github.com/cboxdoerfer/ddb_waveform_seekbar";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.deudz ];
-  };
-}
diff --git a/pkgs/by-name/de/deadbeefPlugins/package.nix b/pkgs/by-name/de/deadbeefPlugins/package.nix
new file mode 100644
index 000000000000..4cfff202c069
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/package.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  callPackage,
+}:
+
+lib.packagesFromDirectoryRecursive {
+  inherit callPackage;
+  directory = ./plugins;
+}
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/headerbar-gtk3.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/headerbar-gtk3.nix
new file mode 100644
index 000000000000..e3b474a345a4
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/headerbar-gtk3.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  libxml2,
+  deadbeef,
+  glib,
+  gtk3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deadbeef-headerbar-gtk3-plugin";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "saivert";
+    repo = "ddb_misc_headerbar_GTK3";
+    rev = "v${finalAttrs.version}";
+    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+    libxml2
+  ];
+  buildInputs = [
+    deadbeef
+    glib
+    gtk3
+  ];
+
+  # Choose correct installation path
+  # https://github.com/saivert/ddb_misc_headerbar_GTK3/commit/50ff75f76aa9d40761e352311670a894bfcd5cf6#r30319680
+  makeFlags = [ "pkglibdir=$(out)/lib/deadbeef" ];
+
+  preConfigure = "./autogen.sh";
+
+  meta = {
+    description = "Plug-in that adds GTK 3 header bar to the DeaDBeeF music player";
+    homepage = "https://github.com/saivert/ddb_misc_headerbar_GTK3";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.jtojnar ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/lyricbar.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/lyricbar.nix
new file mode 100644
index 000000000000..8c2e9b34f650
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/lyricbar.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  deadbeef,
+  gtkmm3,
+  libxmlxx3,
+}:
+
+stdenv.mkDerivation {
+  pname = "deadbeef-lyricbar-plugin";
+  version = "unstable-2019-01-29";
+
+  src = fetchFromGitHub {
+    owner = "C0rn3j";
+    repo = "deadbeef-lyricbar";
+    rev = "8f99b92ef827c451c43fc7dff38ae4f15c355e8e";
+    sha256 = "108hx5530f4xm8p9m2bk79nq7jkhcj39ad3vmxb2y6h6l2zv5kwl";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    deadbeef
+    gtkmm3
+    libxmlxx3
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
+  buildFlags = [ "gtk3" ];
+
+  meta = {
+    description = "Plugin for DeaDBeeF audio player that fetches and shows the song’s lyrics";
+    homepage = "https://github.com/C0rn3j/deadbeef-lyricbar";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jtojnar ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/mpris2.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/mpris2.nix
new file mode 100644
index 000000000000..21aceffb970f
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/mpris2.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deadbeef,
+  autoreconfHook,
+  pkg-config,
+  glib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deadbeef-mpris2-plugin";
+  version = "1.16";
+
+  src = fetchFromGitHub {
+    owner = "DeaDBeeF-Player";
+    repo = "deadbeef-mpris2-plugin";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-f6iHgwLdzQJJEquyuUQGWFfOfpjH/Hxh9IqQ5HkYrog=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    deadbeef
+    glib
+  ];
+
+  meta = {
+    description = "MPRISv2 plugin for the DeaDBeeF music player";
+    homepage = "https://github.com/DeaDBeeF-Player/deadbeef-mpris2-plugin/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/musical-spectrum.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/musical-spectrum.nix
new file mode 100644
index 000000000000..4a25d26d7068
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/musical-spectrum.nix
@@ -0,0 +1,50 @@
+{
+  deadbeef,
+  fetchFromGitHub,
+  fftw,
+  glib,
+  gtk3,
+  lib,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "deadbeef-musical-spectrum-plugin";
+  version = "unstable-2020-07-01";
+
+  src = fetchFromGitHub {
+    owner = "cboxdoerfer";
+    repo = "ddb_musical_spectrum";
+    rev = "a97fd4e1168509911ab43ba32d815b5489000a06";
+    sha256 = "0p33wyqi27y0q1mvjv5nn6l3vvqlg6b8yd6k2l07bax670bl0q3g";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    deadbeef
+    fftw
+    glib
+    gtk3
+  ];
+  makeFlags = [ "gtk3" ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/deadbeef
+    install -v -c -m 644 gtk3/ddb_vis_musical_spectrum_GTK3.so $out/lib/deadbeef/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Musical spectrum plugin for the DeaDBeeF music player";
+    homepage = "https://github.com/cboxdoerfer/ddb_musical_spectrum";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.ddelabru ];
+  };
+}
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/playlist-manager.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/playlist-manager.nix
new file mode 100644
index 000000000000..23e5d09955e6
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/playlist-manager.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  deadbeef,
+  gtk3,
+}:
+
+stdenv.mkDerivation {
+  pname = "deadbeef-playlist-manager-plugin";
+  version = "unstable-2021-05-02";
+
+  src = fetchFromGitHub {
+    owner = "kpcee";
+    repo = "deadbeef-playlist-manager";
+    rev = "b1393022b2d9ea0a19b845420146e0fc56cd9c0a";
+    sha256 = "sha256-dsKthlQ0EuX4VhO8K9VTyX3zN8ytzDUbSi/xSMB4xRw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    deadbeef
+    gtk3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/deadbeef/
+    cp *.so $out/lib/deadbeef/
+
+    runHook postInstall
+  '';
+
+  buildFlags = [
+    "CFLAGS=-I${deadbeef}/include/deadbeef"
+    "gtk3"
+  ];
+
+  meta = {
+    description = "Removes duplicate and vanished files from the current playlist";
+    homepage = "https://github.com/kpcee/deadbeef-playlist-manager";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.cmm ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/statusnotifier.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/statusnotifier.nix
new file mode 100644
index 000000000000..3f7479882c59
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/statusnotifier.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  deadbeef,
+  gtk3,
+  perl,
+  libdbusmenu,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deadbeef-statusnotifier-plugin";
+  version = "1.7";
+
+  src = fetchFromGitHub {
+    owner = "vovochka404";
+    repo = "deadbeef-statusnotifier-plugin";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-pDiQn+iHSTNWTO01j/fbEq3P374TMmnUiC5/Jn2hwBI=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    deadbeef
+    gtk3
+    libdbusmenu
+  ];
+
+  buildFlags = [ "gtk3" ];
+
+  postPatch = ''
+    substituteInPlace tools/glib-mkenums \
+      --replace /usr/bin/perl "${perl}/bin/perl"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/deadbeef
+    cp build/sni_gtk3.so $out/lib/deadbeef
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "DeaDBeeF StatusNotifier Plugin";
+    homepage = "https://github.com/vovochka404/deadbeef-statusnotifier-plugin";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.kurnevsky ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/vgmstream.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/vgmstream.nix
new file mode 100644
index 000000000000..98669ee1c13d
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/vgmstream.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  deadbeef,
+  vgmstream,
+  mpg123,
+  libvorbis,
+  ffmpeg,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deadbeef-vgmstream-plugin";
+  version = "2026-06-22";
+
+  src = fetchFromGitHub {
+    owner = "jchv";
+    repo = "deadbeef-vgmstream";
+    rev = finalAttrs.version;
+    hash = "sha256-pX6uhrLgJ2sWwm2tR45YuYbICrP8fKgOD/TXV79bHn4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    deadbeef
+    mpg123
+    libvorbis
+    ffmpeg.dev
+  ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "DEADBEEF_ROOT=${deadbeef}" ];
+  installFlags = [ "DEADBEEF_ROOT=$(out)" ];
+
+  postUnpack = ''
+    rm -rf $sourceRoot/vgmstream
+    cp --no-preserve=mode,ownership -LR ${vgmstream.src} $sourceRoot/vgmstream
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Streaming video game music decoder plugin for the DeaDBeeF music player";
+    homepage = "https://github.com/jchv/deadbeef-vgmstream";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.jchw ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/de/deadbeefPlugins/plugins/waveform-seekbar.nix b/pkgs/by-name/de/deadbeefPlugins/plugins/waveform-seekbar.nix
new file mode 100644
index 000000000000..487a17425917
--- /dev/null
+++ b/pkgs/by-name/de/deadbeefPlugins/plugins/waveform-seekbar.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deadbeef,
+  pkg-config,
+  gtk3,
+  sqlite,
+}:
+
+stdenv.mkDerivation {
+  pname = "deadbeef-waveform-seekbar-plugin";
+  version = "0-unstable-2024-11-13";
+
+  # using a fork because original throws a compilation error
+  src = fetchFromGitHub {
+    owner = "Jbsco";
+    repo = "ddb_waveform_seekbar";
+    rev = "2e5ea867a77e37698524d22f41fc59ffae16e63d";
+    hash = "sha256-m6lBF+Yq1gah6kjb9VvIsjVg1i++08JPLzcLLMt+8J8=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    deadbeef
+    gtk3
+    sqlite
+  ];
+  makeFlags = [ "gtk3" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/deadbeef/
+    install -v -c -m 644 gtk3/ddb_misc_waveform_GTK3.so $out/lib/deadbeef/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Waveform Seekbar plugin for DeaDBeeF audio player";
+    homepage = "https://github.com/cboxdoerfer/ddb_waveform_seekbar";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.deudz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4ccbaaa5d70..95e2712e1b18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8521,17 +8521,6 @@ with pkgs;
       extraIntegrations = extras;
     };
 
-  deadbeefPlugins = recurseIntoAttrs {
-    headerbar-gtk3 = callPackage ../applications/audio/deadbeef/plugins/headerbar-gtk3.nix { };
-    lyricbar = callPackage ../applications/audio/deadbeef/plugins/lyricbar.nix { };
-    mpris2 = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
-    musical-spectrum = callPackage ../applications/audio/deadbeef/plugins/musical-spectrum.nix { };
-    statusnotifier = callPackage ../applications/audio/deadbeef/plugins/statusnotifier.nix { };
-    playlist-manager = callPackage ../applications/audio/deadbeef/plugins/playlist-manager.nix { };
-    vgmstream = callPackage ../applications/audio/deadbeef/plugins/vgmstream.nix { };
-    waveform-seekbar = callPackage ../applications/audio/deadbeef/plugins/waveform-seekbar.nix { };
-  };
-
   inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
 
   djview4 = djview;
