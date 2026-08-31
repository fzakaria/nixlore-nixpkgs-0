From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unisic: init at 0.8.4
Date: Mon, 31 Aug 2026 07:07:59 +0000
Message-ID: <558269.patch.5cb32ba9b3c1@nixpkgs.nixlore.dev>
In-Reply-To: <558269@nixpkgs.nixlore.dev>
References: <558269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558269/commits/5cb32ba9b3c1438a21aed3e4955378d7a573f9fb
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unisic/package.nix | 117 +++++++++++++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/un/unisic/package.nix

diff --git a/pkgs/by-name/un/unisic/package.nix b/pkgs/by-name/un/unisic/package.nix
new file mode 100644
index 000000000000..26798af3ee1e
--- /dev/null
+++ b/pkgs/by-name/un/unisic/package.nix
@@ -0,0 +1,117 @@
+{
+  cmake,
+  curl,
+  fetchFromGitHub,
+  ffmpeg,
+  grim,
+  kdePackages,
+  leptonica,
+  lib,
+  libarchive,
+  libinput,
+  libx11,
+  libxcb,
+  libxext,
+  libxfixes,
+  ninja,
+  pipewire,
+  pkg-config,
+  qt6,
+  stdenv,
+  tesseract,
+  udev,
+  wayland,
+  wayland-scanner,
+  wl-clipboard,
+  zxing-cpp,
+  zip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unisic";
+  version = "0.8.4";
+
+  src = fetchFromGitHub {
+    owner = "unisic";
+    repo = "unisic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3hPiXO607oF5rYNzt1R6XEP7AswhzxjtJ6+VsOvtSfk=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.qttools
+    qt6.wrapQtAppsHook
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    curl
+    kdePackages.kguiaddons
+    kdePackages.layer-shell-qt
+    kdePackages.plasma-wayland-protocols
+    leptonica
+    libarchive
+    libinput
+    libx11
+    libxcb
+    libxext
+    libxfixes
+    pipewire
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    qt6.qtsvg
+    qt6.qtwayland
+    tesseract
+    udev
+    wayland
+    zxing-cpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeBool "UNISIC_DEV_BUILD" false)
+    (lib.cmakeBool "BUILD_TESTING" true)
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        curl
+        ffmpeg
+        grim
+        pipewire
+        wl-clipboard
+        zip
+      ]
+    }"
+    "--set-default TESSDATA_PREFIX ${tesseract}/share/tessdata"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    export HOME=$(mktemp -d)
+    export XDG_RUNTIME_DIR=$(mktemp -d)
+    QT_QPA_PLATFORM=offscreen ctest --output-on-failure
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Screen capture, annotation, recording, and sharing tool";
+    homepage = "https://unisic.app/";
+    changelog = "https://github.com/unisic/unisic/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "unisic";
+    platforms = lib.platforms.linux;
+  };
+})
