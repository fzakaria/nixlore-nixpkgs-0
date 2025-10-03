From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librealsense: install udev rules
Date: Fri, 03 Oct 2025 15:19:03 +0000
Message-ID: <448261.patch.1ab1f64e6448@nixpkgs.nixlore.dev>
In-Reply-To: <448261@nixpkgs.nixlore.dev>
References: <448261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448261/commits/1ab1f64e64483a4011102d71ffebe68cab52519f
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, it's problematic to use realsense cameras on NixOS
without being root. This change ensures that when `librealsense` is
added to `services.udev.packages`, all users will have access to
realsense cameras.
---
 pkgs/development/libraries/librealsense/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 77efee9a7023..3ae70cc4b155 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -106,6 +106,13 @@ stdenv'.mkDerivation rec {
   postInstall = ''
     substituteInPlace $out/lib/cmake/realsense2/realsense2Targets.cmake \
     --replace-fail "\''${_IMPORT_PREFIX}/include" "$dev/include"
+
+    # udev rules allow all users to access realsense cameras.
+    # On NixOS, this is enabled by adding librealsense to services.udev.packages.
+    install -D -t $out/libexec/librealsense/ ../config/usb-R200-in
+    substituteInPlace ../config/99-realsense-libusb.rules \
+      --replace-fail "/usr/local/bin/usb-R200-in_udev" "$out/libexec/librealsense/usb-R200-in"
+    install -m 644 -D -t $out/etc/udev/rules.d/ ../config/99-realsense-libusb.rules
   ''
   + lib.optionalString enablePython ''
     cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
