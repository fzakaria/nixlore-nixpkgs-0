From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbladerf: rename from libbladeRF, enable strictDeps & structuredAttrs
Date: Sun, 08 Feb 2026 21:06:34 +0000
Message-ID: <488485.patch.8905042dd37b@nixpkgs.nixlore.dev>
In-Reply-To: <488485@nixpkgs.nixlore.dev>
References: <488485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488485/commits/8905042dd37b0360101f93eece152762d4370814
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 nixos/modules/hardware/bladeRF.nix            |  4 +-
 pkgs/by-name/du/dump1090-fa/package.nix       |  4 +-
 pkgs/by-name/li/libbladeRF/clang-fix.patch    | 12 ---
 pkgs/by-name/li/libbladeRF/package.nix        | 82 ------------------
 pkgs/by-name/li/libbladerf/clang-fix.patch    | 12 +++
 pkgs/by-name/li/libbladerf/package.nix        | 85 +++++++++++++++++++
 pkgs/by-name/sa/satdump/package.nix           |  4 +-
 pkgs/by-name/sd/sdrangel/package.nix          |  4 +-
 pkgs/by-name/sd/sdrpp/package.nix             |  4 +-
 pkgs/by-name/so/soapybladerf/package.nix      |  4 +-
 pkgs/by-name/sr/srsran/package.nix            |  4 +-
 pkgs/by-name/ur/urh/package.nix               |  4 +-
 .../gnuradio-modules/bladeRF/default.nix      |  4 +-
 .../gnuradio-modules/osmosdr/default.nix      |  4 +-
 .../haskell-modules/hackage-packages.nix      |  6 +-
 pkgs/top-level/aliases.nix                    |  1 +
 16 files changed, 121 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/li/libbladeRF/clang-fix.patch
 delete mode 100644 pkgs/by-name/li/libbladeRF/package.nix
 create mode 100644 pkgs/by-name/li/libbladerf/clang-fix.patch
 create mode 100644 pkgs/by-name/li/libbladerf/package.nix

diff --git a/nixos/modules/hardware/bladeRF.nix b/nixos/modules/hardware/bladeRF.nix
index 15bd99bc0cdb..52e31a220bb2 100644
--- a/nixos/modules/hardware/bladeRF.nix
+++ b/nixos/modules/hardware/bladeRF.nix
@@ -17,14 +17,14 @@ in
       description = ''
         Enables udev rules for BladeRF devices. By default grants access
         to users in the "bladerf" group. You may want to install the
-        libbladeRF package.
+        libbladerf package.
       '';
     };
 
   };
 
   config = lib.mkIf cfg.enable {
-    services.udev.packages = [ pkgs.libbladeRF ];
+    services.udev.packages = [ pkgs.libbladerf ];
     users.groups.bladerf = { };
   };
 }
diff --git a/pkgs/by-name/du/dump1090-fa/package.nix b/pkgs/by-name/du/dump1090-fa/package.nix
index 941f75fbf06a..fb2a2b389048 100644
--- a/pkgs/by-name/du/dump1090-fa/package.nix
+++ b/pkgs/by-name/du/dump1090-fa/package.nix
@@ -5,7 +5,7 @@
   fetchpatch2,
   pkg-config,
   hackrf,
-  libbladeRF,
+  libbladerf,
   libusb1,
   limesuite,
   ncurses,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     hackrf
-    libbladeRF
+    libbladerf
     libusb1
     ncurses
     rtl-sdr
diff --git a/pkgs/by-name/li/libbladeRF/clang-fix.patch b/pkgs/by-name/li/libbladeRF/clang-fix.patch
deleted file mode 100644
index cb792e0cbc3e..000000000000
--- a/pkgs/by-name/li/libbladeRF/clang-fix.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-Fix clang build: https://github.com/Nuand/bladeRF/pull/1045.patch
---- a/host/utilities/bladeRF-cli/src/cmd/flash_image.c
-+++ b/host/utilities/bladeRF-cli/src/cmd/flash_image.c
-@@ -68,7 +68,7 @@ static int handle_param(const char *param, char *val,
-             status = CLI_RET_INVPARAM;
-         } else {
-             for (i = 0; i < len && status == 0; i++) {
--                if (val[i] >= 'a' || val[i] <= 'f') {
-+                if (val[i] >= 'a' && val[i] <= 'f') {
-                     val[i] -= 'a' - 'A';
-                 } else if (!((val[i] >= '0' && val[i] <= '9') ||
-                              (val[i] >= 'A' && val[i] <= 'F'))) {
diff --git a/pkgs/by-name/li/libbladeRF/package.nix b/pkgs/by-name/li/libbladeRF/package.nix
deleted file mode 100644
index cb340b8bad73..000000000000
--- a/pkgs/by-name/li/libbladeRF/package.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  git,
-  doxygen,
-  help2man,
-  ncurses,
-  tecla,
-  libusb1,
-  curl,
-  udev,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libbladeRF";
-  version = "2025.10";
-
-  src = fetchFromGitHub {
-    owner = "Nuand";
-    repo = "bladeRF";
-    tag = finalAttrs.version;
-    hash = "sha256-gp+OnAlECGZs4+JEWNX5Gt7LYdTFJUItpmDdJgeoJO4=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # fix clang build: https://github.com/Nuand/bladeRF/pull/1045
-    ./clang-fix.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    git
-    doxygen
-    help2man
-  ];
-  # ncurses used due to https://github.com/Nuand/bladeRF/blob/ab4fc672c8bab4f8be34e8917d3f241b1d52d0b8/host/utilities/bladeRF-cli/CMakeLists.txt#L208
-  buildInputs = [
-    tecla
-    libusb1
-    curl
-    ncurses
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
-
-  # Fixup shebang
-  prePatch = "patchShebangs host/utilities/bladeRF-cli/src/cmd/doc/generate.bash";
-
-  # Let us avoid net-tools as a dependency.
-  postPatch = ''
-    sed -i 's/$(hostname)/hostname/' host/utilities/bladeRF-cli/src/cmd/doc/generate.bash
-  '';
-
-  doInstallCheck = true;
-
-  cmakeFlags = [
-    "-DBUILD_DOCUMENTATION=ON"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DUDEV_RULES_PATH=etc/udev/rules.d"
-    "-DINSTALL_UDEV_RULES=ON"
-    "-DBLADERF_GROUP=bladerf"
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable -Wno-error=tautological-overlap-compare";
-  };
-
-  hardeningDisable = [ "fortify" ];
-
-  meta = {
-    homepage = "https://nuand.com/libbladeRF-doc";
-    description = "Supporting library of the BladeRF SDR opensource hardware";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ markuskowa ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/li/libbladerf/clang-fix.patch b/pkgs/by-name/li/libbladerf/clang-fix.patch
new file mode 100644
index 000000000000..cb792e0cbc3e
--- /dev/null
+++ b/pkgs/by-name/li/libbladerf/clang-fix.patch
@@ -0,0 +1,12 @@
+Fix clang build: https://github.com/Nuand/bladeRF/pull/1045.patch
+--- a/host/utilities/bladeRF-cli/src/cmd/flash_image.c
++++ b/host/utilities/bladeRF-cli/src/cmd/flash_image.c
+@@ -68,7 +68,7 @@ static int handle_param(const char *param, char *val,
+             status = CLI_RET_INVPARAM;
+         } else {
+             for (i = 0; i < len && status == 0; i++) {
+-                if (val[i] >= 'a' || val[i] <= 'f') {
++                if (val[i] >= 'a' && val[i] <= 'f') {
+                     val[i] -= 'a' - 'A';
+                 } else if (!((val[i] >= '0' && val[i] <= '9') ||
+                              (val[i] >= 'A' && val[i] <= 'F'))) {
diff --git a/pkgs/by-name/li/libbladerf/package.nix b/pkgs/by-name/li/libbladerf/package.nix
new file mode 100644
index 000000000000..4229ed6aba8e
--- /dev/null
+++ b/pkgs/by-name/li/libbladerf/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  git,
+  doxygen,
+  help2man,
+  ncurses,
+  tecla,
+  libusb1,
+  curl,
+  udev,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libbladerf";
+  version = "2025.10";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Nuand";
+    repo = "bladeRF";
+    tag = finalAttrs.version;
+    hash = "sha256-gp+OnAlECGZs4+JEWNX5Gt7LYdTFJUItpmDdJgeoJO4=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # fix clang build: https://github.com/Nuand/bladeRF/pull/1045
+    ./clang-fix.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    git
+    doxygen
+    help2man
+  ];
+  # ncurses used due to https://github.com/Nuand/bladeRF/blob/ab4fc672c8bab4f8be34e8917d3f241b1d52d0b8/host/utilities/bladeRF-cli/CMakeLists.txt#L208
+  buildInputs = [
+    tecla
+    libusb1
+    curl
+    ncurses
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+
+  # Fixup shebang
+  prePatch = "patchShebangs host/utilities/bladeRF-cli/src/cmd/doc/generate.bash";
+
+  # Let us avoid net-tools as a dependency.
+  postPatch = ''
+    sed -i 's/$(hostname)/hostname/' host/utilities/bladeRF-cli/src/cmd/doc/generate.bash
+  '';
+
+  doInstallCheck = true;
+
+  cmakeFlags = [
+    "-DBUILD_DOCUMENTATION=ON"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-DUDEV_RULES_PATH=etc/udev/rules.d"
+    "-DINSTALL_UDEV_RULES=ON"
+    "-DBLADERF_GROUP=bladerf"
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable -Wno-error=tautological-overlap-compare";
+  };
+
+  hardeningDisable = [ "fortify" ];
+
+  meta = {
+    homepage = "https://nuand.com/libbladeRF-doc";
+    description = "Supporting library of the BladeRF SDR opensource hardware";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
index dade08c808b2..4b19725024e0 100644
--- a/pkgs/by-name/sa/satdump/package.nix
+++ b/pkgs/by-name/sa/satdump/package.nix
@@ -39,7 +39,7 @@
   libad9361,
   libiio,
   withSourceBladeRF ? true,
-  libbladeRF,
+  libbladerf,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     libad9361
     libiio
   ]
-  ++ lib.optionals withSourceBladeRF [ libbladeRF ];
+  ++ lib.optionals withSourceBladeRF [ libbladerf ];
 
   cmakeFlags = [ (lib.cmakeBool "BUILD_GUI" withGUI) ];
 
diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 203ac01b72c9..72fc35a3fa87 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -24,7 +24,7 @@
   libpulseaudio,
   libusb1,
   limesuite,
-  libbladeRF,
+  libbladerf,
   mbelib,
   ninja,
   opencv4,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     hackrf
     hidapi
-    libbladeRF
+    libbladerf
     libiio
     libopus
     libpulseaudio
diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
index e6789ff39352..4585ff31dd66 100644
--- a/pkgs/by-name/sd/sdrpp/package.nix
+++ b/pkgs/by-name/sd/sdrpp/package.nix
@@ -18,7 +18,7 @@
   airspyhf,
   audio_source ? true,
   bladerf_source ? stdenv.hostPlatform.isLinux,
-  libbladeRF,
+  libbladerf,
   dragonlabs_source ? true,
   libdlcr,
   file_source ? true,
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux libx11
   ++ lib.optional airspy_source airspy
   ++ lib.optional airspyhf_source airspyhf
-  ++ lib.optional bladerf_source libbladeRF
+  ++ lib.optional bladerf_source libbladerf
   ++ lib.optional dragonlabs_source libdlcr
   ++ lib.optional hackrf_source hackrf
   ++ lib.optional limesdr_source limesuite
diff --git a/pkgs/by-name/so/soapybladerf/package.nix b/pkgs/by-name/so/soapybladerf/package.nix
index 2228bfc01b69..6f4c47ad96d2 100644
--- a/pkgs/by-name/so/soapybladerf/package.nix
+++ b/pkgs/by-name/so/soapybladerf/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   pkg-config,
-  libbladeRF,
+  libbladerf,
   soapysdr,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     pkg-config
   ];
   buildInputs = [
-    libbladeRF
+    libbladerf
     soapysdr
   ];
 
diff --git a/pkgs/by-name/sr/srsran/package.nix b/pkgs/by-name/sr/srsran/package.nix
index a49abe56173f..5b94a15d78be 100644
--- a/pkgs/by-name/sr/srsran/package.nix
+++ b/pkgs/by-name/sr/srsran/package.nix
@@ -12,7 +12,7 @@
   pcsclite,
   uhd,
   soapysdr-with-plugins,
-  libbladeRF,
+  libbladerf,
   zeromq,
   enableLteRates ? false,
   enableAvx ? stdenv.hostPlatform.avxSupport,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcsclite
     uhd
     soapysdr-with-plugins
-    libbladeRF
+    libbladerf
     zeromq
   ];
 
diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 7beff4db9e02..88cb34c0bafd 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -8,7 +8,7 @@
   airspy,
   limesuite,
   libiio,
-  libbladeRF,
+  libbladerf,
   makeDesktopItem,
   copyDesktopItems,
   qt5,
@@ -42,7 +42,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     airspy
     limesuite
     libiio
-    libbladeRF
+    libbladerf
   ]
   ++ lib.optional USRPSupport uhd
   ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
diff --git a/pkgs/development/gnuradio-modules/bladeRF/default.nix b/pkgs/development/gnuradio-modules/bladeRF/default.nix
index 406fee83202e..c0d6b0556ef4 100644
--- a/pkgs/development/gnuradio-modules/bladeRF/default.nix
+++ b/pkgs/development/gnuradio-modules/bladeRF/default.nix
@@ -8,7 +8,7 @@
   doxygen,
   gmp,
   gnuradio,
-  libbladeRF,
+  libbladerf,
   mpir,
   osmosdr,
   python,
@@ -31,7 +31,7 @@ mkDerivation {
     doxygen
     gmp
     gnuradio
-    libbladeRF
+    libbladerf
     mpir
     osmosdr
     spdlog
diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
index edfd4ac5aad6..45e6d4e41ca6 100644
--- a/pkgs/development/gnuradio-modules/osmosdr/default.nix
+++ b/pkgs/development/gnuradio-modules/osmosdr/default.nix
@@ -23,7 +23,7 @@
   icu,
   airspy,
   hackrf,
-  libbladeRF,
+  libbladerf,
   rtl-sdr,
   soapysdr-with-plugins,
   features ? { },
@@ -95,7 +95,7 @@ mkDerivation (finalAttrs: {
       # Other features don't have dependencies but can still be disabled in the
       # `features` argument.
       airspy = [ airspy ];
-      bladerf = [ libbladeRF ];
+      bladerf = [ libbladerf ];
       hackrf = [ hackrf ];
       rtl = [ rtl-sdr ];
       soapy = [ soapysdr-with-plugins ];
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e4046f6bc884..045f083d1a3d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -342137,7 +342137,7 @@ self: {
       bindings-DSL,
       bytestring,
       hlint,
-      libbladeRF,
+      libbladerf,
     }:
     mkDerivation {
       pname = "hlibBladeRF";
@@ -342148,7 +342148,7 @@ self: {
         bindings-DSL
         bytestring
       ];
-      libraryPkgconfigDepends = [ libbladeRF ];
+      libraryPkgconfigDepends = [ libbladerf ];
       testHaskellDepends = [
         base
         hlint
@@ -342158,7 +342158,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { inherit (pkgs) libbladeRF; };
+  ) { inherit (pkgs) libbladerf; };
 
   hlibcpuid = callPackage (
     { mkDerivation, base }:
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09eb7d582112..27a0b28fda11 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1176,6 +1176,7 @@ mapAliases {
   libayatana-indicator-gtk3 = throw "'libayatana-indicator-gtk3' has been renamed to/replaced by 'libayatana-indicator'"; # Converted to throw 2025-10-27
   libbaseencode = throw "'libbaseencode' has been removed because it was deprecated and archived upstream. Consider using 'libcotp' instead"; # Added 2026-01-15
   libbencodetools = throw "'libbencodetools' has been renamed to/replaced by 'bencodetools'"; # Converted to throw 2025-10-27
+  libbladeRF = libbladerf; # Added 2026-07-05
   libbpf_1 = throw "'libbpf_1' has been renamed to/replaced by 'libbpf'"; # Converted to throw 2025-10-27
   libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
   libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
