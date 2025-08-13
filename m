From: "teohz" <gitstuff@teohz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cctv-viewer: init at 0.1.9-unstable-2025-06-13
Date: Wed, 13 Aug 2025 15:31:24 +0000
Message-ID: <433424.patch.d068f46f9173@nixpkgs.nixlore.dev>
In-Reply-To: <433424@nixpkgs.nixlore.dev>
References: <433424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433424/commits/d068f46f9173762849e2a2c99231b0123ca34ce8
X-GitHub-Login: teohz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cctv-viewer/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/cc/cctv-viewer/package.nix

diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
new file mode 100644
index 000000000000..089b55b0c568
--- /dev/null
+++ b/pkgs/by-name/cc/cctv-viewer/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt5,
+  ffmpeg,
+  gtest,
+  libva,
+}:
+
+stdenv.mkDerivation {
+  pname = "cctv-viewer";
+  version = "0.1.9-unstable-2025-06-13";
+
+  src = fetchFromGitHub {
+    owner = "iEvgeny";
+    repo = "cctv-viewer";
+    rev = "8a8fff2612ae2123b8be156c954a29706383b480";
+    hash = "sha256-Euw9S+iONAEENkFwo169x/+pcyeTXLe8wb70KKjv3bE=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+    qt5.qttools
+    gtest
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtquickcontrols2
+    qt5.qtsvg
+    qt5.qtmultimedia
+    qt5.qtgraphicaleffects
+    ffmpeg
+    libva
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D cctv-viewer --target-directory=$out/bin
+    install -Dm644 $src/cctv-viewer.desktop --target-directory=$out/share/applications
+    install -Dm644 $src/images/cctv-viewer.svg --target-directory=$out/share/icons/hicolor/scalable/apps
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Viewer and mounter for video streams";
+    homepage = "https://cctv-viewer.org";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ teohz ];
+    platforms = lib.platforms.linux;
+  };
+}
