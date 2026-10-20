From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libperseus-sdr: init at 0.8.2
Date: Tue, 20 Oct 2026 06:04:57 +0000
Message-ID: <576256.patch.9dc5708ae7b1@nixpkgs.nixlore.dev>
In-Reply-To: <576256@nixpkgs.nixlore.dev>
References: <576256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576256/commits/9dc5708ae7b1abff15e0ef87709e405589268cf3
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libperseus-sdr/package.nix | 56 ++++++++++++++++++++++
 pkgs/by-name/sd/sdrpp/package.nix          |  4 +-
 2 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libperseus-sdr/package.nix

diff --git a/pkgs/by-name/li/libperseus-sdr/package.nix b/pkgs/by-name/li/libperseus-sdr/package.nix
new file mode 100644
index 000000000000..0fd9ec46478d
--- /dev/null
+++ b/pkgs/by-name/li/libperseus-sdr/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libusb1,
+  nix-update-script,
+  pkg-config,
+  xxd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libperseus-sdr";
+  version = "0.8.2";
+  src = fetchFromGitHub {
+    owner = "Microtelecom";
+    repo = "libperseus-sdr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sjWaR9APDNr6sR9G8wn1nnR2yb4Wu0g4h8xO4zp1uzM=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    xxd
+  ];
+
+  buildInputs = [ libusb1 ];
+
+  postPatch = ''
+    patchShebangs generate_fpga_code.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Perseus Software Defined Radio Control Library for Linux";
+    homepage = "http://microtelecom.it/perseus/";
+    downloadPage = "https://github.com/Microtelecom/libperseus-sdr/releases";
+    changelog = "https://github.com/Microtelecom/libperseus-sdr/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ VZstless ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
index e6789ff39352..5678a43206f1 100644
--- a/pkgs/by-name/sd/sdrpp/package.nix
+++ b/pkgs/by-name/sd/sdrpp/package.nix
@@ -28,8 +28,9 @@
   limesdr_source ? true,
   limesuite,
   network_source ? true,
-  # needs libperseus-sdr, not yet available in nixpks
+  # this package is too old to be default installed
   perseus_source ? false,
+  libperseus-sdr,
   plutosdr_source ? stdenv.hostPlatform.isLinux,
   libiio,
   libad9361,
@@ -124,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional dragonlabs_source libdlcr
   ++ lib.optional hackrf_source hackrf
   ++ lib.optional limesdr_source limesuite
+  ++ lib.optional perseus_source libperseus-sdr
   ++ lib.optionals rtl_sdr_source [
     rtl-sdr-osmocom
     libusb1
