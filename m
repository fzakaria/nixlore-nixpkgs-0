From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] welle-io: move to by-name
Date: Sat, 03 Jan 2026 01:42:04 +0000
Message-ID: <476463.patch.badd54e68e48@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/badd54e68e48f8ed3522528dbb766259f19d1def
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/welle-io/default.nix | 87 --------------------
 pkgs/by-name/we/welle-io/package.nix         | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 83 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/applications/radio/welle-io/default.nix
 create mode 100644 pkgs/by-name/we/welle-io/package.nix

diff --git a/pkgs/applications/radio/welle-io/default.nix b/pkgs/applications/radio/welle-io/default.nix
deleted file mode 100644
index ba6a49a7e710..000000000000
--- a/pkgs/applications/radio/welle-io/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  qtbase,
-  qtcharts,
-  qtmultimedia,
-  qt5compat,
-  faad2,
-  rtl-sdr,
-  soapysdr-with-plugins,
-  libusb-compat-0_1,
-  fftwSinglePrec,
-  lame,
-  mpg123,
-  unixtools,
-  withFlac ? true,
-  flac,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "welle-io";
-  version = "2.7";
-
-  src = fetchFromGitHub {
-    owner = "AlbrechtL";
-    repo = "welle.io";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-+xjwvxFrv++XF6Uhm/ZwkseuToz3LtqCfTD18GiwNyw=";
-  };
-
-  patches = [
-    # https://github.com/AlbrechtL/welle.io/pull/853
-    (fetchpatch {
-      name = "cmake3_16.patch";
-      url = "https://github.com/AlbrechtL/welle.io/commit/c7581c251b5fe2408b45365e0f2c5efc7f01fd19.patch";
-      hash = "sha256-e282lwCstwsRFGCtFT39CBn1jTvkA9bxa5t6Nk8mc98=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    unixtools.xxd
-  ];
-
-  buildInputs = [
-    faad2
-    fftwSinglePrec
-    lame
-    libusb-compat-0_1
-    mpg123
-    qtbase
-    qtcharts
-    qtmultimedia
-    qt5compat
-    rtl-sdr
-    soapysdr-with-plugins
-  ]
-  ++ lib.optional withFlac flac;
-
-  cmakeFlags = [
-    "-DRTLSDR=true"
-    "-DSOAPYSDR=true"
-  ]
-  ++ lib.optional withFlac "-DFLAC=true";
-
-  meta = {
-    description = "DAB/DAB+ Software Radio";
-    homepage = "https://www.welle.io/";
-    maintainers = with lib.maintainers; [
-      ck3d
-      markuskowa
-    ];
-    license = lib.licenses.gpl2Only;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ]
-    ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/we/welle-io/package.nix b/pkgs/by-name/we/welle-io/package.nix
new file mode 100644
index 000000000000..623eff5967c0
--- /dev/null
+++ b/pkgs/by-name/we/welle-io/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  qt6,
+  faad2,
+  rtl-sdr,
+  soapysdr-with-plugins,
+  libusb-compat-0_1,
+  fftwSinglePrec,
+  lame,
+  mpg123,
+  unixtools,
+  withFlac ? true,
+  flac,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "welle-io";
+  version = "2.7";
+
+  src = fetchFromGitHub {
+    owner = "AlbrechtL";
+    repo = "welle.io";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+xjwvxFrv++XF6Uhm/ZwkseuToz3LtqCfTD18GiwNyw=";
+  };
+
+  patches = [
+    # https://github.com/AlbrechtL/welle.io/pull/853
+    (fetchpatch {
+      name = "cmake3_16.patch";
+      url = "https://github.com/AlbrechtL/welle.io/commit/c7581c251b5fe2408b45365e0f2c5efc7f01fd19.patch";
+      hash = "sha256-e282lwCstwsRFGCtFT39CBn1jTvkA9bxa5t6Nk8mc98=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+    unixtools.xxd
+  ];
+
+  buildInputs = [
+    faad2
+    fftwSinglePrec
+    lame
+    libusb-compat-0_1
+    mpg123
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qtmultimedia
+    qt6.qt5compat
+    rtl-sdr
+    soapysdr-with-plugins
+  ]
+  ++ lib.optional withFlac flac;
+
+  cmakeFlags = [
+    "-DRTLSDR=true"
+    "-DSOAPYSDR=true"
+  ]
+  ++ lib.optional withFlac "-DFLAC=true";
+
+  meta = {
+    description = "DAB/DAB+ Software Radio";
+    homepage = "https://www.welle.io/";
+    maintainers = with lib.maintainers; [
+      ck3d
+      markuskowa
+    ];
+    license = lib.licenses.gpl2Only;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ]
+    ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bac6de25f7fe..7dd77b6608a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10121,8 +10121,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  welle-io = qt6Packages.callPackage ../applications/radio/welle-io { };
-
   wireshark = qt6Packages.callPackage ../applications/networking/sniffers/wireshark {
     libpcap = libpcap.override { withBluez = stdenv.hostPlatform.isLinux; };
   };
