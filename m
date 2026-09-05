From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] kdePackages.aeroshell-kwin-components: init at 6.7.0-unstable-2026-08-08
Date: Sat, 05 Sep 2026 10:45:38 +0000
Message-ID: <560156.patch.50042b8bfdc2@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/50042b8bfdc2132d0915bdb78aeda7a645763634
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |   1 +
 .../aeroshell-kwin-components/default.nix     | 127 ++++++++++++++++++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/kde/third-party/aeroshell-kwin-components/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 0ab255526fb9..da3137daa2f9 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -91,6 +91,7 @@ let
         polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
 
+        aeroshell-kwin-components = self.callPackage ./third-party/aeroshell-kwin-components { };
         aerothemeplasma = self.callPackage ./third-party/aerothemeplasma { };
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
diff --git a/pkgs/kde/third-party/aeroshell-kwin-components/default.nix b/pkgs/kde/third-party/aeroshell-kwin-components/default.nix
new file mode 100644
index 000000000000..33474f67ea79
--- /dev/null
+++ b/pkgs/kde/third-party/aeroshell-kwin-components/default.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  kcmutils,
+  kcolorscheme,
+  kconfig,
+  kconfigwidgets,
+  kcoreaddons,
+  kcrash,
+  kdecoration,
+  kguiaddons,
+  ki18n,
+  kiconthemes,
+  kio,
+  kirigami,
+  knotifications,
+  kservice,
+  ksvg,
+  kwidgetsaddons,
+  kwin,
+  kwin-x11,
+  kwindowsystem,
+  libepoxy,
+  libx11,
+  libxcb,
+  nix-update-script,
+  pkg-config,
+  qtbase,
+  qtdeclarative,
+  qttools,
+  qtwayland,
+  vulkan-headers,
+  vulkan-loader,
+  wayland-protocols,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aeroshell-kwin-components";
+  version = "6.7.0-unstable-2026-08-08";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitgud.io";
+    owner = "aeroshell";
+    repo = "aeroshell-kwin-components";
+    rev = "ba5b59a4b5270a71a17768e0e7a22dc1be926833";
+    hash = "sha256-w+C0bNbf23GIyDcAtjqfDsRXI1dTx2KqU7x+6/cG4rE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kcmutils
+    kcolorscheme
+    kconfig
+    kconfigwidgets
+    kcoreaddons
+    kcrash
+    kdecoration
+    kguiaddons
+    ki18n
+    kiconthemes
+    kio
+    kirigami
+    knotifications
+    kservice
+    ksvg
+    kwidgetsaddons
+    kwin
+    kwin-x11
+    kwindowsystem
+    libepoxy
+    libx11
+    libxcb
+    qtbase
+    qtdeclarative
+    qttools
+    qtwayland
+    vulkan-headers
+    vulkan-loader
+    wayland-protocols
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "KWIN_BUILD_WAYLAND" true)
+  ];
+
+  postInstall = ''
+    # The Wayland build already installs shared data, rules, and translations, so omit them from the X11 build
+    cmake -S .. -B build-x11 -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$out -DBUILD_TESTING=OFF \
+      -DKWIN_BUILD_WAYLAND=OFF -DKWIN_INSTALL_MISC=OFF
+    cmake --build build-x11 -j$NIX_BUILD_CORES
+    cmake --install build-x11
+
+    ln -s kwin $out/share/kwin-x11
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=Plasma/${lib.versions.majorMinor finalAttrs.version}" ];
+  };
+
+  meta = {
+    description = "AeroShell components related to KWin";
+    homepage = "https://gitgud.io/aeroshell/aeroshell-kwin-components";
+    license = with lib.licenses; [
+      agpl3Only
+      cc0
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.linux;
+  };
+})
