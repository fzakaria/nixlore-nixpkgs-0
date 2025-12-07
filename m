From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] freebsd.usbconfig: init
Date: Sun, 07 Dec 2025 05:38:54 +0000
Message-ID: <468621.patch.2ffb2191deb0@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/2ffb2191deb09e329e594481007e1c3dcdc5ae15
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/usbconfig.nix            | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix b/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix
new file mode 100644
index 000000000000..b1a5e313a2ff
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  mkDerivation,
+  libusb,
+}:
+mkDerivation {
+  path = "usr.sbin/usbconfig";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  buildInputs = [
+    libusb
+  ];
+
+  meta.mainProgram = "usbconfig";
+  meta.platforms = lib.platforms.freebsd;
+}
