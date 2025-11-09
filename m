From: "Alexandre Ros" <alexland7219@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 07:45:40 +0000
Message-ID: <459992.patch.f640ab99a9d1@nixpkgs.nixlore.dev>
In-Reply-To: <459992@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992/commits/f640ab99a9d1368af30c181957d9b88693c6aa14
X-GitHub-Login: alexandre-ros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qusb2snes/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/qu/qusb2snes/package.nix

diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
new file mode 100644
index 000000000000..7d1b74825860
--- /dev/null
+++ b/pkgs/by-name/qu/qusb2snes/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt6,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qusb2snes";
+  version = "0.7.35";
+
+  src = fetchFromGitHub {
+    owner = "Skarsnik";
+    repo = "QUsb2snes";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-521L4awWr4L2W12vAZUMheq4plXUXKYo4d3S6AfHgPA=";
+  };
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+    installShellFiles
+  ];
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebsockets
+    qt6.qtserialport
+  ];
+  qmakeFlags = [
+    "QUsb2snes.pro"
+    "CONFIG+=release"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    installBin QUsb2Snes
+    installManPage --name QUsb2Snes.1 QUsb2Snes.manpage.1
+    install -Dm644 ui/icons/cheer128x128.png $out/share/icons/hicolor/128x128/apps/fr.nyo.QUsb2Snes.png
+    install -Dm644 QUsb2Snes.desktop $out/share/applications/fr.nyo.QUsb2Snes.desktop
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Websocket server that provides a unified protocol for accessing SNES (or SNES emulators) software";
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://skarsnik.github.io/QUsb2snes/";
+    platforms = lib.platforms.linux;
+    badPlatforms = lib.platforms.darwin;
+    mainProgram = "QUsb2Snes";
+    maintainers = with lib.maintainers; [ alexland7219 ];
+  };
+}
