From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-wormhole: init at 1.0.2
Date: Mon, 31 Aug 2026 15:24:52 +0000
Message-ID: <558446.patch.5ff28a0db1ef@nixpkgs.nixlore.dev>
In-Reply-To: <558446@nixpkgs.nixlore.dev>
References: <558446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558446/commits/5ff28a0db1efeb1dbdf9a0082ada41c428f7b850
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../xdg-desktop-portal-wormhole/package.nix   | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-wormhole/package.nix

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-wormhole/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-wormhole/package.nix
new file mode 100644
index 000000000000..7171edb55b30
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-wormhole/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  wayland-scanner,
+  glib,
+  pipewire,
+  wayland,
+  wayland-protocols,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xdg-desktop-portal-wormhole";
+  version = "1.0.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AstraSuite";
+    repo = "Wormhole";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NCttrS5eXXuSYNiynu2jTlpt3brPnS8nNJEAQqcXcuI=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/main.cpp \
+      --replace-fail 'app.setApplicationVersion("1.0.0");' 'app.setApplicationVersion("${finalAttrs.version}");'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    qt6.qtmultimedia
+    glib
+    pipewire
+    wayland
+    wayland-protocols
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "WORMHOLE_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "INIT_SYSTEM" "systemd")
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "QT_QPA_PLATFORM=offscreen wormhole --version";
+    };
+  };
+
+  meta = {
+    description = "XDG Desktop Portal for Caelestia Shell";
+    homepage = "https://github.com/AstraSuite/Wormhole";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "wormhole";
+    platforms = lib.platforms.linux;
+  };
+})
