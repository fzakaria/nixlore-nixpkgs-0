From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ais-catcher: init at 0.70
Date: Fri, 26 Jun 2026 22:49:50 +0000
Message-ID: <535848.patch.e34ed0fe1c49@nixpkgs.nixlore.dev>
In-Reply-To: <535848@nixpkgs.nixlore.dev>
References: <535848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535848/commits/e34ed0fe1c49d88d375dded049351efbea138af5
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/ais-catcher/package.nix | 81 +++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ai/ais-catcher/package.nix

diff --git a/pkgs/by-name/ai/ais-catcher/package.nix b/pkgs/by-name/ai/ais-catcher/package.nix
new file mode 100644
index 000000000000..b890b7116879
--- /dev/null
+++ b/pkgs/by-name/ai/ais-catcher/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  installShellFiles,
+  rtl-sdr,
+  libusb1,
+  zlib,
+  openssl,
+  soxr,
+  libsamplerate,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ais-catcher";
+  version = "0.70";
+
+  src = fetchFromGitHub {
+    owner = "jvde-github";
+    repo = "AIS-catcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YDkqIoW3DDwUfAJftvfnmsIQYCq9ujYrB8RvZRiIexg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    rtl-sdr
+    libusb1
+    zlib
+    openssl
+    soxr
+    libsamplerate
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "RTLSDR" true)
+    (lib.cmakeBool "ZLIB" true)
+    (lib.cmakeBool "OPENSSL" true)
+    (lib.cmakeBool "SOXR" true)
+    (lib.cmakeBool "SAMPLERATE" true)
+
+    # Proprietary or otherwise unused SDR backends and features.
+    (lib.cmakeBool "SOAPYSDR" false)
+    (lib.cmakeBool "AIRSPY" false)
+    (lib.cmakeBool "AIRSPYHF" false)
+    (lib.cmakeBool "SDRPLAY" false)
+    (lib.cmakeBool "HACKRF" false)
+    (lib.cmakeBool "HYDRASDR" false)
+    (lib.cmakeBool "ZMQ" false)
+    (lib.cmakeBool "PSQL" false)
+    (lib.cmakeBool "SQLITE" false)
+    (lib.cmakeBool "NMEA2000" false)
+    (lib.cmakeBool "WEBVIEWER" false)
+  ];
+
+  # Upstream ships no install rule; install the single binary directly.
+  installPhase = ''
+    runHook preInstall
+    installBin AIS-catcher
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "AIS receiver and decoder for RTL-SDR and other SDR hardware";
+    homepage = "https://github.com/jvde-github/AIS-catcher";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.darkone ];
+    mainProgram = "AIS-catcher";
+    platforms = lib.platforms.linux;
+  };
+})
