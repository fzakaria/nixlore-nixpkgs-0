From: "DDoSolitary" <DDoSolitary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.libdbusmenu: init at 0.9.3+16
Date: Thu, 19 Mar 2026 10:10:50 +0000
Message-ID: <501275.patch.36bfe204e496@nixpkgs.nixlore.dev>
In-Reply-To: <501275@nixpkgs.nixlore.dev>
References: <501275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501275/commits/36bfe204e49658d1ad15255b61c2597962ec8723
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert f6c87dff6581ce22aa72c5baec16db94564d6b53 and fix CMake 4
compatibility.

It is an optional dependency of libsForQt5.knotifications. Without it
tray icons of Qt 5 apps will show empty context menu on KDE.
---
 pkgs/by-name/li/libdbusmenu-qt5/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/libdbusmenu-qt5/package.nix

diff --git a/pkgs/by-name/li/libdbusmenu-qt5/package.nix b/pkgs/by-name/li/libdbusmenu-qt5/package.nix
new file mode 100644
index 000000000000..6006818ae947
--- /dev/null
+++ b/pkgs/by-name/li/libdbusmenu-qt5/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libdbusmenu-qt5";
+  version = "0.9.3+16";
+
+  src = fetchgit {
+    url = "https://git.launchpad.net/ubuntu/+source/libdbusmenu-qt";
+    rev = "import/${version}.04.20160218-1";
+    hash = "sha256-nXZv1m/dQv8vt+xPS7WTC8nKfbEJ45WtZ8vVBencPg0=";
+  };
+
+  buildInputs = [ libsForQt5.qtbase ];
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DWITH_DOC=OFF"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    homepage = "https://launchpad.net/libdbusmenu-qt";
+    description = "Provides a Qt implementation of the DBusMenu spec";
+    maintainers = [ lib.maintainers.ttuegel ];
+    inherit (libsForQt5.qtbase.meta) platforms;
+    license = lib.licenses.lgpl2;
+  };
+}
