From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] probe-rs-udev-rules: init at 1.0.0
Date: Mon, 28 Jul 2025 13:14:08 +0000
Message-ID: <429085.patch.c906cca1238d@nixpkgs.nixlore.dev>
In-Reply-To: <429085@nixpkgs.nixlore.dev>
References: <429085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429085/commits/c906cca1238d94e4d63fe5bba6f5872697c81900
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides official udev rules for debugging probes used with probe-rs,
fetched directly from upstream. Uses TAG+="uaccess" for modern
systemd-logind based access control.
---
 .../pr/probe-rs-udev-rules/package.nix        | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pr/probe-rs-udev-rules/package.nix

diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
new file mode 100644
index 000000000000..0aa9c9d61948
--- /dev/null
+++ b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "probe-rs-udev-rules";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://probe.rs/files/69-probe-rs.rules";
+    hash = "sha256-yjxld5ebm2jpfyzkw+vngBfHu5Nfh2ioLUKQQDY4KYo=";
+  };
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontUnpack = true;
+  doInstallCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 644 $src $out/lib/udev/rules.d/69-probe-rs.rules
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Udev rules for probe-rs debugging probes";
+    longDescription = ''
+      This package provides official udev rules for debugging probes used with
+      probe-rs, including ST-LINK, SEGGER J-Link, FTDI-based devices,
+      Espressif USB JTAG, CMSIS-DAP compatible adapters, and WCH Link adapters.
+
+      The rules use TAG+="uaccess" to grant access to locally logged-in users
+      via systemd-logind, eliminating the need for manual group configuration.
+    '';
+    homepage = "https://probe.rs/docs/getting-started/probe-setup/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ wvhulle ];
+  };
+}
