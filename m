From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golden-cheetah: fix bluetooth on darwin
Date: Thu, 11 Jun 2026 23:22:53 +0000
Message-ID: <530885.patch.99202c0024ac@nixpkgs.nixlore.dev>
In-Reply-To: <530885@nixpkgs.nixlore.dev>
References: <530885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530885/commits/99202c0024ac2c097c27350f34b98357d0b4b54e
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes issues with nixpkgs' qt that currently prevents it from properly
recognizing the need for and link bluetooth permissions into the final binary.

Assisted-by: Claude (Fable)

See also: https://github.com/NixOS/nixpkgs/issues/530884
---
 pkgs/by-name/go/golden-cheetah/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/go/golden-cheetah/package.nix b/pkgs/by-name/go/golden-cheetah/package.nix
index 6cd729e4b1d6..ce92af0ef822 100644
--- a/pkgs/by-name/go/golden-cheetah/package.nix
+++ b/pkgs/by-name/go/golden-cheetah/package.nix
@@ -90,6 +90,14 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's,^#LIBUSB_INSTALL.*,LIBUSB_INSTALL = ${libusb-compat-0_1},' src/gcconfig.pri
     sed -i 's,^#LIBUSB_INCLUDE.*,LIBUSB_INCLUDE = ${libusb-compat-0_1.dev}/include,' src/gcconfig.pri
     sed -i 's,^#LIBUSB_LIBS.*,LIBUSB_LIBS = -L${libusb-compat-0_1}/lib -lusb,' src/gcconfig.pri
+  ''
+  # required to generate `src/goldencheetah_plugin_import.cpp` and link
+  # qdarwinbluetoothpermission for functional BLE on darwin
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cat >> src/gcconfig.pri <<'EOF'
+    QTPLUGIN += qdarwinbluetoothpermission
+    QT_PLUGIN.qdarwinbluetoothpermission.PATH = ${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}
+    EOF
   '';
 
   installPhase =
