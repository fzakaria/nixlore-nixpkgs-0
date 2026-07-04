From: "SED4906" <sed4906birdie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quester: init at 0.1.0
Date: Sat, 04 Jul 2026 12:00:34 +0000
Message-ID: <538351.patch.5b86c406f614@nixpkgs.nixlore.dev>
In-Reply-To: <538351@nixpkgs.nixlore.dev>
References: <538351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538351/commits/5b86c406f6144468eff1803a8524fca3f92d034e
X-GitHub-Login: SED4906
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quester/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/qu/quester/package.nix

diff --git a/pkgs/by-name/qu/quester/package.nix b/pkgs/by-name/qu/quester/package.nix
new file mode 100644
index 000000000000..d3423ce26e26
--- /dev/null
+++ b/pkgs/by-name/qu/quester/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  cmake,
+  fftw,
+  kdePackages,
+  libhwy,
+  libmpdclient,
+  projectm_3,
+  libpulseaudio,
+  pipewire,
+  pkg-config,
+  buildPackages,
+  fetchgit,
+  pkgsBuildTarget,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "quester";
+  version = "0.1.0";
+
+  src = fetchgit {
+    url = "https://codeberg.org/anoraktrend/quester";
+    rev = "b7c600244e6d391398014ef9a44898e22659dd39";
+    hash = "sha256-IE0a1zvg+AzIt4T1vloItE+a+qdA2HCrKlIcMg6bwc8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    fftw
+    kdePackages.extra-cmake-modules
+    kdePackages.qtbase
+    kdePackages.qtdeclarative
+    kdePackages.qtmultimedia
+    libhwy
+    libmpdclient
+    projectm_3
+    libpulseaudio
+    pipewire
+    pkg-config
+  ];
+
+  postPatch = ''
+    sed -i '147,149d' CMakeLists.txt
+  '';
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://codeberg.org/anoraktrend/quester";
+    description = "A QML-based MPD Client.";
+    longDescription = ''
+      A modern, visually rich MPD client built with Qt 6 and QML
+
+      Quester is a desktop client for the Music Player Daemon (MPD). It provides a fluid user interface focused on album art and visual feedback. Built using C++ and Qt Quick (QML), it aims to offer a lightweight yet visually appealing way to browse and play your music library.
+    '';
+    license = lib.licenses.mit;
+    mainProgram = "quester";
+    maintainers = with lib.maintainers; [
+      sed4906
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
