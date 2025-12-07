From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] freebsd.libusb: init
Date: Sun, 07 Dec 2025 05:39:08 +0000
Message-ID: <468621.patch.1ff0d9d3f255@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/1ff0d9d3f255ebcefd277dc2f605fc58fac2436f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix
new file mode 100644
index 000000000000..1318d967b7b6
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libusb";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  postInstall = ''
+    mv $out/data/pkgconfig $out/lib/pkgconfig
+  '';
+
+  meta.platforms = lib.platforms.freebsd;
+}
