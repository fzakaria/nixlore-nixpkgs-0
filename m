From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] soapysdr: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:20 +0000
Message-ID: <510598.patch.75fef8b911b1@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/75fef8b911b1bc6f28fb0faa40bfaaf8838d0380
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapysdr/default.nix  | 85 -------------------
 .../so/soapysdr-with-plugins/package.nix      | 34 ++++++++
 pkgs/by-name/so/soapysdr/package.nix          | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 18 ----
 4 files changed, 119 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/radio/soapysdr/default.nix
 create mode 100644 pkgs/by-name/so/soapysdr-with-plugins/package.nix
 create mode 100644 pkgs/by-name/so/soapysdr/package.nix

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
deleted file mode 100644
index cabb13b6f0f2..000000000000
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  libusb-compat-0_1,
-  ncurses,
-  usePython ? false,
-  python ? null,
-  swig,
-  extraPackages ? [ ],
-  buildPackages,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "soapysdr";
-  # Don't forget to change passthru.abiVersion
-  version = "0.8.1-unstable-2025-10-05-03";
-
-  src = fetchFromGitHub {
-    owner = "pothosware";
-    repo = "SoapySDR";
-
-    # update to include latest patch for newer cmake support
-    rev = "1667b4e6301d7ad47b340dcdcd6e9969bf57d843";
-    hash = "sha256-UCpYBUb2k1bHy1z2Mvmv+1ZX1BloSsPrTydFV3Ga3Os=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-  buildInputs = [
-    libusb-compat-0_1
-    ncurses
-  ]
-  ++ lib.optionals usePython [
-    python
-    swig
-  ];
-
-  propagatedBuildInputs = lib.optionals usePython [ python.pkgs.numpy ];
-
-  cmakeFlags = lib.optionals usePython [ "-DUSE_PYTHON_CONFIG=ON" ];
-
-  postFixup = lib.optionalString (extraPackages != [ ]) (
-    # Join all plugins via symlinking
-    lib.pipe extraPackages [
-      (map (pkg: ''
-        ${buildPackages.lndir}/bin/lndir -silent ${pkg} $out
-      ''))
-      lib.concatStrings
-    ]
-    + ''
-      # Needed for at least the remote plugin server
-      for file in $out/bin/*; do
-          wrapProgram "$file" --prefix SOAPY_SDR_PLUGIN_PATH : ${lib.escapeShellArg (lib.makeSearchPath finalAttrs.passthru.searchPath extraPackages)}
-      done
-    ''
-  );
-
-  passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    # SOAPY_SDR_ABI_VERSION defined in include/SoapySDR/Version.h
-    abiVersion = "0.8-3";
-    searchPath = "lib/SoapySDR/modules${finalAttrs.passthru.abiVersion}";
-  };
-
-  meta = {
-    homepage = "https://github.com/pothosware/SoapySDR";
-    description = "Vendor and platform neutral SDR support library";
-    license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [
-      markuskowa
-      numinit
-    ];
-    mainProgram = "SoapySDRUtil";
-    pkgConfigModules = [ "SoapySDR" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/so/soapysdr-with-plugins/package.nix b/pkgs/by-name/so/soapysdr-with-plugins/package.nix
new file mode 100644
index 000000000000..7a15466cf6b8
--- /dev/null
+++ b/pkgs/by-name/so/soapysdr-with-plugins/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  lib,
+  soapysdr,
+  limesuite,
+  soapyairspy,
+  soapyaudio,
+  soapybladerf,
+  soapyhackrf,
+  soapyplutosdr,
+  soapyremote,
+  soapyrtlsdr,
+  soapyuhd,
+  python ? null,
+  usePython ? false,
+}:
+
+soapysdr.override {
+  extraPackages = [
+    limesuite
+    soapyairspy
+    soapyaudio
+    soapybladerf
+    soapyhackrf
+    soapyplutosdr
+    soapyremote
+    soapyrtlsdr
+  ]
+  ++ (lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    soapyuhd
+  ]);
+
+  inherit python usePython;
+}
diff --git a/pkgs/by-name/so/soapysdr/package.nix b/pkgs/by-name/so/soapysdr/package.nix
new file mode 100644
index 000000000000..cabb13b6f0f2
--- /dev/null
+++ b/pkgs/by-name/so/soapysdr/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  makeWrapper,
+  libusb-compat-0_1,
+  ncurses,
+  usePython ? false,
+  python ? null,
+  swig,
+  extraPackages ? [ ],
+  buildPackages,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soapysdr";
+  # Don't forget to change passthru.abiVersion
+  version = "0.8.1-unstable-2025-10-05-03";
+
+  src = fetchFromGitHub {
+    owner = "pothosware";
+    repo = "SoapySDR";
+
+    # update to include latest patch for newer cmake support
+    rev = "1667b4e6301d7ad47b340dcdcd6e9969bf57d843";
+    hash = "sha256-UCpYBUb2k1bHy1z2Mvmv+1ZX1BloSsPrTydFV3Ga3Os=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    libusb-compat-0_1
+    ncurses
+  ]
+  ++ lib.optionals usePython [
+    python
+    swig
+  ];
+
+  propagatedBuildInputs = lib.optionals usePython [ python.pkgs.numpy ];
+
+  cmakeFlags = lib.optionals usePython [ "-DUSE_PYTHON_CONFIG=ON" ];
+
+  postFixup = lib.optionalString (extraPackages != [ ]) (
+    # Join all plugins via symlinking
+    lib.pipe extraPackages [
+      (map (pkg: ''
+        ${buildPackages.lndir}/bin/lndir -silent ${pkg} $out
+      ''))
+      lib.concatStrings
+    ]
+    + ''
+      # Needed for at least the remote plugin server
+      for file in $out/bin/*; do
+          wrapProgram "$file" --prefix SOAPY_SDR_PLUGIN_PATH : ${lib.escapeShellArg (lib.makeSearchPath finalAttrs.passthru.searchPath extraPackages)}
+      done
+    ''
+  );
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    # SOAPY_SDR_ABI_VERSION defined in include/SoapySDR/Version.h
+    abiVersion = "0.8-3";
+    searchPath = "lib/SoapySDR/modules${finalAttrs.passthru.abiVersion}";
+  };
+
+  meta = {
+    homepage = "https://github.com/pothosware/SoapySDR";
+    description = "Vendor and platform neutral SDR support library";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [
+      markuskowa
+      numinit
+    ];
+    mainProgram = "SoapySDRUtil";
+    pkgConfigModules = [ "SoapySDR" ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61809863fdeb..0c47dbaef155 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7380,24 +7380,6 @@ with pkgs;
     scheme = guile;
   };
 
-  soapysdr = callPackage ../applications/radio/soapysdr { };
-
-  soapysdr-with-plugins = callPackage ../applications/radio/soapysdr {
-    extraPackages = [
-      limesuite
-      soapyairspy
-      soapyaudio
-      soapybladerf
-      soapyhackrf
-      soapyplutosdr
-      soapyremote
-      soapyrtlsdr
-    ]
-    ++ (lib.optionals stdenv.hostPlatform.isLinux [
-      soapyuhd
-    ]);
-  };
-
   spandsp = callPackage ../development/libraries/spandsp { };
   spandsp3 = callPackage ../development/libraries/spandsp/3.nix { };
 
