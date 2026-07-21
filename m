From: "Anninzy" <143312793+Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprcapture: init at 0.2.6-0.56.0
Date: Tue, 21 Jul 2026 06:13:36 +0000
Message-ID: <544078.patch.28b2deb88f03@nixpkgs.nixlore.dev>
In-Reply-To: <544078@nixpkgs.nixlore.dev>
References: <544078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544078/commits/28b2deb88f034a12e29aa178d50ecb0216f19956
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/hyprcapture.nix   | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index dda8a3b3a80e..b3cb4aa31fa2 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -39,6 +39,7 @@ let
     { hy3 = import ./hy3.nix; }
     { hypr-darkwindow = import ./hypr-darkwindow.nix; }
     { hypr-dynamic-cursors = import ./hypr-dynamic-cursors.nix; }
+    { hyprcapture = import ./hyprcapture.nix; }
     { hyprfocus = import ./hyprfocus.nix; }
     { hyprgrass = import ./hyprgrass.nix; }
     { hyprspace = import ./hyprspace.nix; }
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix
new file mode 100644
index 000000000000..05c544d9382e
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  mkHyprlandPlugin,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  kdePackages,
+  nlohmann_json,
+  hyprland,
+  nix-update-script,
+}:
+
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hyprcapture";
+  version = "0.2.6-0.56.0";
+
+  src = fetchFromGitHub {
+    owner = "gfhdhytghd";
+    repo = "HyprCapture";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a3xTocd0xCYqSQAByjotOa8M2PscdGQFDIlkTp/kFRo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtsvg
+    kdePackages.layer-shell-qt
+    nlohmann_json
+  ];
+
+  cmakeFlags = [
+    "-DHYPRCAPTURE_DEFAULT_HELPER_PATH=${placeholder "out"}/bin/hyprcapture-ui"
+    "-DHYPRCAPTURE_TRUSTED_BIN_DIRS=${hyprland}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hyprland-only screenshot and recording tool";
+    homepage = "https://github.com/gfhdhytghd/HyprCapture";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ anninzy ];
+  };
+})
