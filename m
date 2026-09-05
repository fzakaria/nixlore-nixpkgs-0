From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kdePackages.smod: init at 6.7.4-unstable-2026-08-23
Date: Sat, 05 Sep 2026 10:45:37 +0000
Message-ID: <560156.patch.0bb6bd9b81cf@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/0bb6bd9b81cf56e50bac3549209131c3cb5d059f
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                  |   1 +
 pkgs/kde/third-party/smod/default.nix | 132 ++++++++++++++++++++++++++
 2 files changed, 133 insertions(+)
 create mode 100644 pkgs/kde/third-party/smod/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 4c79e7f8cec3..0ab255526fb9 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -98,6 +98,7 @@ let
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
+        smod = self.callPackage ./third-party/smod { };
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
     );
diff --git a/pkgs/kde/third-party/smod/default.nix b/pkgs/kde/third-party/smod/default.nix
new file mode 100644
index 000000000000..72796e1ff822
--- /dev/null
+++ b/pkgs/kde/third-party/smod/default.nix
@@ -0,0 +1,132 @@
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
+  pname = "smod";
+  version = "6.7.4-unstable-2026-08-23";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitgud.io";
+    owner = "aeroshell";
+    repo = "smod";
+    rev = "44bbe37c8680df37779d157ac119a5f28f4fca78";
+    hash = "sha256-Ha2K+BwptTH3YEHQRZt2Rdav68h6qKYWcTB8NA3ocoA=";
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
+  ];
+
+  postInstall = ''
+    export PKG_CONFIG_PATH=$out/lib/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}
+
+    cmake -S .. -B build-smodglow-x11 \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DCMAKE_INSTALL_PREFIX=$out \
+      -DCMAKE_INSTALL_LIBDIR=$out/lib \
+      -DBUILD_DECORATION=OFF \
+      -DBUILD_EFFECT=OFF \
+      -DBUILD_EFFECTX11=ON \
+      -DBUILD_TESTING=OFF \
+      -DKDE_INSTALL_PLUGINDIR=$out/${qtbase.qtPluginPrefix}
+    cmake --build build-smodglow-x11 -j$NIX_BUILD_CORES
+    cmake --install build-smodglow-x11
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=Plasma/${lib.versions.majorMinor finalAttrs.version}" ];
+  };
+
+  meta = {
+    description = "AeroShell SMOD KDecoration3 engine";
+    homepage = "https://gitgud.io/aeroshell/smod";
+    license = with lib.licenses; [
+      agpl3Only
+      bsd3
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+      mit
+    ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.linux;
+  };
+})
