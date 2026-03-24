From: "Noderyos" <vincent.bsod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdlcr: init at 0.3.0
Date: Tue, 24 Mar 2026 20:24:48 +0000
Message-ID: <503148.patch.eb776e66184f@nixpkgs.nixlore.dev>
In-Reply-To: <503148@nixpkgs.nixlore.dev>
References: <503148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503148/commits/eb776e66184f6b039b34d79e94080569867ab8c1
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/by-name/li/libdlcr/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/libdlcr/package.nix

diff --git a/pkgs/by-name/li/libdlcr/package.nix b/pkgs/by-name/li/libdlcr/package.nix
new file mode 100644
index 000000000000..549e16ffbc67
--- /dev/null
+++ b/pkgs/by-name/li/libdlcr/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  cmake,
+  pkg-config,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdlcr";
+  version = "0.3.0";
+
+  src = fetchzip {
+    url = "https://dragnlabs.com/host-tools/dlcr_host_v${finalAttrs.version}.zip";
+    hash = "sha256-DOoc02woE10tU+8CDaYC0Xezvma06+UbhVuGFEiG67c=";
+    stripRoot = false;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ libusb1 ];
+
+  postPatch = ''
+    # Workaround based on
+    # https://github.com/NixOS/nixpkgs/issues/144170
+
+    substituteInPlace libdlcr.pc.in --replace-fail "\''${prefix}/" ""
+  '';
+
+  meta = {
+    description = "Dragon Labs CR-8 Host Driver and Utilities";
+    homepage = "https://dragnlabs.com/";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ noderyos ];
+  };
+})
