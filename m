From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qopenhd: init at 2.6-evo
Date: Tue, 07 Oct 2025 20:36:18 +0000
Message-ID: <449643.patch.c7acd993b353@nixpkgs.nixlore.dev>
In-Reply-To: <449643@nixpkgs.nixlore.dev>
References: <449643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449643/commits/c7acd993b3535233c5894e56f66c3a9f45436cf0
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qopenhd/package.nix | 84 +++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/qo/qopenhd/package.nix

diff --git a/pkgs/by-name/qo/qopenhd/package.nix b/pkgs/by-name/qo/qopenhd/package.nix
new file mode 100644
index 000000000000..53fe7bd02615
--- /dev/null
+++ b/pkgs/by-name/qo/qopenhd/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+  pkg-config,
+  ffmpeg,
+  gst_all_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "QOpenHD";
+  version = "2.6.0-unstable-2025-09-09";
+  gitRev = "821d6b9cfa7198e2ce582af10e4365685a8bb510";
+
+  src = fetchFromGitHub {
+    owner = "OpenHD";
+    repo = "QOpenHD";
+    rev = finalAttrs.gitRev;
+    hash = "sha256-IWg2S1Kl+FoUQ53sO24s7q9NfYMlEF/gnca2OAMhKpg=";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    ffmpeg
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    qt5.qtcharts
+    qt5.qtmultimedia
+    qt5.qtquickcontrols2
+    qt5.qtspeech
+  ];
+
+  mavlinkHeadersSrc = fetchFromGitHub {
+    owner = "OpenHD";
+    repo = "mavlink-headers";
+    rev = "a34e186e2ec6c6a2add840254691a6719606e189";
+    hash = "sha256-s4hIsLhXIaitIwQE6tgJEtHVYeqpP5LnuNNxVrrIJfY=";
+  };
+
+  postPatch = ''
+    echo "Injecting mavlink-headers source to the expected location ..."
+    # Doesn't like this to be a symlink
+    mkdir -p lib/mavlink-headers
+    cp -r ${finalAttrs.mavlinkHeadersSrc}/* lib/mavlink-headers/
+
+    substituteInPlace git.pri \
+      --replace-fail \
+        'QOPENHD_GIT_VERSION = $$system(git describe --always --tags --abbrev=0 --dirty)' \
+        'QOPENHD_GIT_VERSION = "${finalAttrs.version}"'
+
+    substituteInPlace git.pri \
+      --replace-fail \
+        'QOPENHD_GIT_COMMIT_HASH = $$system(git rev-parse HEAD)' \
+        'QOPENHD_GIT_COMMIT_HASH = "${finalAttrs.gitRev}"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    ls -lisa release/
+    cp release/QOpenHD $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "QOpenHD";
+    longDescription = ''
+      QOpenHD is the default OpenHD companion app that runs on the OHD Ground station
+      or any other "external" devices connected to the ground station.
+    '';
+    homepage = "https://openhdfpv.org/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ marijanp ];
+    platforms = lib.platforms.linux;
+  };
+})
