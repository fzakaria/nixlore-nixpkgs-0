From: "Niels Ganser" <niels@ganser.consulting>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bequiet-udev-rules: init at version 0-unstable-2026-07-21
Date: Thu, 19 Feb 2026 18:08:40 +0000
Message-ID: <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
In-Reply-To: <492195@nixpkgs.nixlore.dev>
References: <492195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195/commits/7f6242e2412cd5ca12ef82a024d5f10239c72abe
X-GitHub-Login: niels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These udev rules are required for a user to administer bequiet peripherals
(such as keyboards and mice) through the https://iocenter.bequiet.com
web application.

They are sourced from https://iocenter.bequiet.com/update-udev.sh which
the aforementioned web application prompts the user to execute when
access isn't yet allowed.

This package was modeled after the existing wooting-udev-rules package.
---
 .../be/bequiet-udev-rules/bequiet.rules       | 16 ++++++++
 .../by-name/be/bequiet-udev-rules/package.nix | 40 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/be/bequiet-udev-rules/bequiet.rules
 create mode 100644 pkgs/by-name/be/bequiet-udev-rules/package.nix

diff --git a/pkgs/by-name/be/bequiet-udev-rules/bequiet.rules b/pkgs/by-name/be/bequiet-udev-rules/bequiet.rules
new file mode 100644
index 000000000000..c4c2b583c31c
--- /dev/null
+++ b/pkgs/by-name/be/bequiet-udev-rules/bequiet.rules
@@ -0,0 +1,16 @@
+SUBSYSTEM=="usb", ATTR{bInterfaceNumber}=="02", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0001", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTR{bInterfaceNumber}=="02", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0002", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTR{bInterfaceNumber}=="02", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0003", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTR{bInterfaceNumber}=="02", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0005", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTR{bInterfaceNumber}=="02", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0007", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0009", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="000a", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0010", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0011", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0016", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0017", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0023", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0024", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0025", TAG+="bequiet"
+SUBSYSTEM=="usb", ATTRS{idVendor}=="373f", ATTRS{idProduct}=="0026", TAG+="bequiet"
+KERNEL=="hidraw*", SUBSYSTEM=="hidraw", TAGS=="bequiet", MODE="0660", TAG+="uaccess"
diff --git a/pkgs/by-name/be/bequiet-udev-rules/package.nix b/pkgs/by-name/be/bequiet-udev-rules/package.nix
new file mode 100644
index 000000000000..2830a537f024
--- /dev/null
+++ b/pkgs/by-name/be/bequiet-udev-rules/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "bequiet-udev-rules";
+  version = "0-unstable-2026-07-21";
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -Dpm644 $src $out/lib/udev/rules.d/70-bequiet.rules
+  '';
+
+  meta = {
+    homepage = "https://iocenter.bequiet.com";
+    description = "udev rules that give logged in users permissions to administer bequiet peripherals";
+    platforms = lib.platforms.linux;
+    # We think they are so simple that they are uncopyrightable
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [
+      niels
+    ];
+  };
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  # Source: https://iocenter.bequiet.com/update-udev.sh
+  src = [ ./bequiet.rules ];
+
+  strictDeps = true;
+}
