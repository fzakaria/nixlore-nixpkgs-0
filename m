From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qradiolink: migrate to by-name
Date: Fri, 03 Oct 2025 15:31:09 +0000
Message-ID: <448267.patch.558024d84987@nixpkgs.nixlore.dev>
In-Reply-To: <448267@nixpkgs.nixlore.dev>
References: <448267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448267/commits/558024d849879dd859636553e33e86caaf74d0a2
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/radio/qradiolink/default.nix | 119 ------------------
 pkgs/by-name/qr/qradiolink/package.nix        | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 119 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/applications/radio/qradiolink/default.nix
 create mode 100644 pkgs/by-name/qr/qradiolink/package.nix

diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
deleted file mode 100644
index 5294232fe854..000000000000
--- a/pkgs/applications/radio/qradiolink/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  libpulseaudio,
-  libconfig,
-  pkg-config,
-  # Needs a gnuradio built with qt gui support
-  gnuradio,
-  log4cpp,
-  thrift,
-  # Not gnuradioPackages'
-  codec2,
-  gmp,
-  gsm,
-  libopus,
-  libjpeg,
-  libsndfile,
-  libftdi,
-  limesuite,
-  soapysdr-with-plugins,
-  protobuf,
-  speex,
-  speexdsp,
-  cppzmq,
-  uhd,
-}:
-
-gnuradio.pkgs.mkDerivation rec {
-  pname = "qradiolink";
-  version = "0.9.1-3";
-
-  src = fetchFromGitHub {
-    owner = "qradiolink";
-    repo = "qradiolink";
-    tag = version;
-    hash = "sha256-0inXfeOSVmJYtNhD6WBExjT43STfBjePomKILxoHO6Q=";
-  };
-
-  patches = [
-    # dmr: add explicit cstdint import
-    (fetchpatch {
-      url = "https://github.com/qradiolink/qradiolink/pull/131/commits/bdd3b47708edf42b281fb9e5507d356d475f3df9.patch";
-      hash = "sha256-Uoi8/IK8yBmfPL7RAkCGuyHdcdJZ+YMxccviY7Z+hXs=";
-    })
-    # qmake: find protobuf via pkg-config
-    (fetchpatch {
-      url = "https://github.com/qradiolink/qradiolink/pull/132/commits/cd3e4bc188a60bc85693fe3de4540c48f325deb4.patch";
-      hash = "sha256-ufSStm0pyDkCUIx0SjVVHZhA4gW7Ip6PiexPg34DsCo=";
-    })
-  ];
-
-  preBuild = ''
-    cd src/ext
-    protoc --cpp_out=. Mumble.proto
-    protoc --cpp_out=. QRadioLink.proto
-    cd -
-  '';
-
-  installPhase = ''
-    install -Dm755 qradiolink -t $out/bin
-    install -Dm644 qradiolink.desktop -t $out/share/applications
-    install -Dm644 src/res/icon.png $out/share/pixmaps/qradiolink.png
-  '';
-
-  buildInputs = [
-    gnuradio.unwrapped.boost
-    codec2
-    gnuradio.unwrapped.logLib
-    # gnuradio uses it's own log library (spdlog), and qradiolink is still
-    # using the old gnuradio log library log4cpp. Perhaps this won't be needed
-    # once the gr_3.10 branch will mature enough to be merged into qradiolink's
-    # master branch.
-    log4cpp
-    gmp
-    libpulseaudio
-    libconfig
-    gsm
-    gnuradio.pkgs.osmosdr
-    libopus
-    libjpeg
-    limesuite
-    soapysdr-with-plugins
-    speex
-    speexdsp
-    gnuradio.qt.qtbase
-    gnuradio.qt.qtmultimedia
-    libftdi
-    libsndfile
-    cppzmq
-    gnuradio.qwt
-    uhd
-    protobuf
-  ]
-  ++ lib.optionals (gnuradio.hasFeature "gr-ctrlport") [
-    thrift
-    gnuradio.unwrapped.python.pkgs.thrift
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-    gnuradio.qt.qmake
-    gnuradio.qt.wrapQtAppsHook
-  ];
-
-  meta = {
-    description = "SDR transceiver application for analog and digital modes";
-    mainProgram = "qradiolink";
-    homepage = "http://qradiolink.org/";
-    license = with lib.licenses; [
-      bsd2
-      gpl3Only
-      lgpl3Only
-      mit
-    ];
-    maintainers = with lib.maintainers; [ markuskowa ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qr/qradiolink/package.nix b/pkgs/by-name/qr/qradiolink/package.nix
new file mode 100644
index 000000000000..5294232fe854
--- /dev/null
+++ b/pkgs/by-name/qr/qradiolink/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  libpulseaudio,
+  libconfig,
+  pkg-config,
+  # Needs a gnuradio built with qt gui support
+  gnuradio,
+  log4cpp,
+  thrift,
+  # Not gnuradioPackages'
+  codec2,
+  gmp,
+  gsm,
+  libopus,
+  libjpeg,
+  libsndfile,
+  libftdi,
+  limesuite,
+  soapysdr-with-plugins,
+  protobuf,
+  speex,
+  speexdsp,
+  cppzmq,
+  uhd,
+}:
+
+gnuradio.pkgs.mkDerivation rec {
+  pname = "qradiolink";
+  version = "0.9.1-3";
+
+  src = fetchFromGitHub {
+    owner = "qradiolink";
+    repo = "qradiolink";
+    tag = version;
+    hash = "sha256-0inXfeOSVmJYtNhD6WBExjT43STfBjePomKILxoHO6Q=";
+  };
+
+  patches = [
+    # dmr: add explicit cstdint import
+    (fetchpatch {
+      url = "https://github.com/qradiolink/qradiolink/pull/131/commits/bdd3b47708edf42b281fb9e5507d356d475f3df9.patch";
+      hash = "sha256-Uoi8/IK8yBmfPL7RAkCGuyHdcdJZ+YMxccviY7Z+hXs=";
+    })
+    # qmake: find protobuf via pkg-config
+    (fetchpatch {
+      url = "https://github.com/qradiolink/qradiolink/pull/132/commits/cd3e4bc188a60bc85693fe3de4540c48f325deb4.patch";
+      hash = "sha256-ufSStm0pyDkCUIx0SjVVHZhA4gW7Ip6PiexPg34DsCo=";
+    })
+  ];
+
+  preBuild = ''
+    cd src/ext
+    protoc --cpp_out=. Mumble.proto
+    protoc --cpp_out=. QRadioLink.proto
+    cd -
+  '';
+
+  installPhase = ''
+    install -Dm755 qradiolink -t $out/bin
+    install -Dm644 qradiolink.desktop -t $out/share/applications
+    install -Dm644 src/res/icon.png $out/share/pixmaps/qradiolink.png
+  '';
+
+  buildInputs = [
+    gnuradio.unwrapped.boost
+    codec2
+    gnuradio.unwrapped.logLib
+    # gnuradio uses it's own log library (spdlog), and qradiolink is still
+    # using the old gnuradio log library log4cpp. Perhaps this won't be needed
+    # once the gr_3.10 branch will mature enough to be merged into qradiolink's
+    # master branch.
+    log4cpp
+    gmp
+    libpulseaudio
+    libconfig
+    gsm
+    gnuradio.pkgs.osmosdr
+    libopus
+    libjpeg
+    limesuite
+    soapysdr-with-plugins
+    speex
+    speexdsp
+    gnuradio.qt.qtbase
+    gnuradio.qt.qtmultimedia
+    libftdi
+    libsndfile
+    cppzmq
+    gnuradio.qwt
+    uhd
+    protobuf
+  ]
+  ++ lib.optionals (gnuradio.hasFeature "gr-ctrlport") [
+    thrift
+    gnuradio.unwrapped.python.pkgs.thrift
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    gnuradio.qt.qmake
+    gnuradio.qt.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "SDR transceiver application for analog and digital modes";
+    mainProgram = "qradiolink";
+    homepage = "http://qradiolink.org/";
+    license = with lib.licenses; [
+      bsd2
+      gpl3Only
+      lgpl3Only
+      mit
+    ];
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 920d1185cf5b..6b9c5c9e1e5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8697,8 +8697,6 @@ with pkgs;
     nodejs = nodejs_22;
   };
 
-  qradiolink = callPackage ../applications/radio/qradiolink { };
-
   qadwaitadecorations-qt6 = callPackage ../by-name/qa/qadwaitadecorations/package.nix {
     useQt6 = true;
   };
