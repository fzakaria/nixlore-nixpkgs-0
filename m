From: "Rolando Cobis" <cobiscalleja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hymission: init at 0.12.1-unstable-2026-11-15
Date: Thu, 19 Nov 2026 02:07:50 +0000
Message-ID: <590197.patch.c901d040d9ca@nixpkgs.nixlore.dev>
In-Reply-To: <590197@nixpkgs.nixlore.dev>
References: <590197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590197/commits/c901d040d9caa1b7473ba10462ed5549eb649bff
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/hymission.nix     | 55 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hymission.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index 6f69720f6f3e..6488c90dee67 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -37,6 +37,7 @@ let
 
   plugins = lib.mergeAttrsList [
     { hy3 = import ./hy3.nix; }
+    { hymission = import ./hymission.nix; }
     { hypr-darkwindow = import ./hypr-darkwindow.nix; }
     { hypr-dynamic-cursors = import ./hypr-dynamic-cursors.nix; }
     { hyprgrass = import ./hyprgrass.nix; }
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hymission.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hymission.nix
new file mode 100644
index 000000000000..27200cd1d73b
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hymission.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  mkHyprlandPlugin,
+  fetchFromGitHub,
+  cmake,
+  glib,
+  gtk4,
+  gtk4-layer-shell,
+  hyprland,
+  libadwaita,
+  lua5_4,
+  python3,
+  wayland,
+}:
+
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hymission";
+  version = "0.12.1-unstable-2026-11-15";
+
+  src = fetchFromGitHub {
+    owner = "gfhdhytghd";
+    repo = "hymission";
+    rev = "4fe476c29203b25b891e22198a330d8acab76d8f";
+    hash = "sha256-caGhCn1gI22igIvjLl6Qs67R4Ej2feGpRQYXEdTsTmo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    gtk4-layer-shell
+    libadwaita
+    lua5_4
+    wayland
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeFeature "HYPRLAND_TEST_EXECUTABLE" "${hyprland}/bin/.Hyprland-wrapped")
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Mission Control overview for Hyprland";
+    homepage = "https://github.com/gfhdhytghd/hymission";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ cRolandoJr ];
+    platforms = hyprland.meta.platforms;
+  };
+})
