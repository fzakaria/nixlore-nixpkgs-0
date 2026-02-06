From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] scopy: init at 2.1.0
Date: Fri, 06 Feb 2026 19:31:15 +0000
Message-ID: <487734.patch.08041482d0e6@nixpkgs.nixlore.dev>
In-Reply-To: <487734@nixpkgs.nixlore.dev>
References: <487734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487734/commits/08041482d0e63efaad8386a1652531530e11cd87
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopy/package.nix | 104 ++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/sc/scopy/package.nix

diff --git a/pkgs/by-name/sc/scopy/package.nix b/pkgs/by-name/sc/scopy/package.nix
new file mode 100644
index 000000000000..07f8fc05a4a2
--- /dev/null
+++ b/pkgs/by-name/sc/scopy/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libsForQt5,
+  extra-cmake-modules,
+  boost,
+  fftw,
+  fftwFloat,
+  glib,
+  libiio,
+  libad9361,
+  libm2k,
+  libserialport,
+  libsigrokdecode,
+  libusb1,
+  libxml2,
+  log4cpp,
+  matio,
+  spdlog,
+  gmp,
+  volk,
+  gnuradio-scopy,
+  gr-scopy,
+  gr-m2k,
+  qwt-multiaxes,
+  genalyzer,
+  libtinyiiod,
+  python3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "scopy";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "scopy";
+    tag = "v${version}";
+    hash = "sha256-Cpz9W17wtVz8YPpMB6soL5ljCgYEDZyrXqtcMtlei30=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+    extra-cmake-modules
+    python3
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libsForQt5.qtdeclarative
+    libsForQt5.qt3d
+    boost
+    fftw
+    fftwFloat
+    glib
+    libiio
+    libad9361
+    libm2k
+    libserialport
+    libsigrokdecode
+    libusb1
+    libxml2
+    log4cpp
+    matio
+    spdlog
+    gmp
+    volk
+    gnuradio-scopy
+    gr-scopy
+    gr-m2k
+    qwt-multiaxes
+    genalyzer
+    libtinyiiod
+    libsForQt5.karchive
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_ALL_PACKAGES=ON"
+    "-DENABLE_TESTING=OFF"
+  ];
+
+  qtWrapperArgs = [
+    "--set SIGROKDECODE_DIR ${libsigrokdecode}/share/libsigrokdecode/decoders"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Software oscilloscope and signal analysis toolset for Analog Devices hardware";
+    homepage = "https://github.com/analogdevicesinc/scopy";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+    mainProgram = "scopy";
+  };
+}
