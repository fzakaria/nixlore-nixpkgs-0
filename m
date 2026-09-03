From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightdeck: init at 1.0.0
Date: Thu, 03 Sep 2026 09:32:03 +0000
Message-ID: <559467.patch.927dda20300d@nixpkgs.nixlore.dev>
In-Reply-To: <559467@nixpkgs.nixlore.dev>
References: <559467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559467/commits/927dda20300d8bf1788d67af231d79c94e1a12cb
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/fl/flightdeck/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/fl/flightdeck/package.nix

diff --git a/pkgs/by-name/fl/flightdeck/package.nix b/pkgs/by-name/fl/flightdeck/package.nix
new file mode 100644
index 000000000000..ceba672d2153
--- /dev/null
+++ b/pkgs/by-name/fl/flightdeck/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  caelestia-shell,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flightdeck";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AstraSuite";
+    repo = "FlightDeck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GXRHPCxjV5vQs/ZDJQDIULQqJu0WSSOJ1Iq5VX6NB8A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+    qt6.qtshadertools
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtshadertools
+    qt6.qtsvg
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FLIGHTDECK_VERSION" finalAttrs.version)
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      --prefix QML2_IMPORT_PATH : "${caelestia-shell.plugin}/${qt6.qtbase.qtQmlPrefix}:${caelestia-shell.m3shapesModule}/${qt6.qtbase.qtQmlPrefix}"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "QT_QPA_PLATFORM=offscreen flightdeck --version";
+    };
+  };
+
+  meta = {
+    description = "Hyprland configuration manager for Caelestia Shell";
+    homepage = "https://github.com/AstraSuite/FlightDeck";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "flightdeck";
+    platforms = lib.platforms.linux;
+  };
+})
