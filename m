From: "jonas-elhs" <jonas.elhs@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hyprcapture: init at 0.2.1-0.55
Date: Mon, 25 May 2026 18:43:44 +0000
Message-ID: <524137.patch.ca4d6e1792e7@nixpkgs.nixlore.dev>
In-Reply-To: <524137@nixpkgs.nixlore.dev>
References: <524137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524137/commits/ca4d6e1792e7e89619266b231dd862d00075e4a7
X-GitHub-Login: jonas-elhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/hyprcapture.nix   | 49 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index dda8a3b3a80e..302ad4ba4fe9 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -45,6 +45,7 @@ let
     { hyprsplit = import ./hyprsplit.nix; }
     (import ./hyprland-plugins.nix)
     { imgborders = import ./imgborders.nix; }
+    { hyprcapture = import ./hyprcapture.nix; }
     (lib.optionalAttrs config.allowAliases {
       hycov = throw "hyprlandPlugins.hycov has been removed because it has been marked as broken since September 2024."; # Added 2025-10-12
       hyprscroller = throw "hyprlandPlugins.hyprscroller has been removed as the upstream project is deprecated. Consider using `hyprlandPlugins.hyprscrolling`."; # Added 2025-05-09
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix
new file mode 100644
index 000000000000..95bcb2825f74
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  cmake,
+  qt6,
+  kdePackages,
+  nlohmann_json,
+  fetchFromGitHub,
+  hyprland,
+  mkHyprlandPlugin,
+  nix-update-script,
+}:
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hyprcapture";
+  version = "0.2.1-0.55";
+
+  src = fetchFromGitHub {
+    owner = "gfhdhytghd";
+    repo = "HyprCapture";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uqeDozWxRz7j/8sJ/EYr3rSmdkRFwl8bTKSVjvf942o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.wrapQtAppsHook
+    kdePackages.layer-shell-qt
+    nlohmann_json
+  ];
+
+  postPatch = ''
+    substituteInPlace src/plugin/session_launcher.cpp \
+      --replace-fail 'const auto helper = firstRunnableHelper(request.defaults.helper);' \
+                     'const std::optional<std::string> helper = std::string("${placeholder "out"}/bin/hyprcapture-ui");'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/gfhdhytghd/HyprCapture";
+    description = "The best screenshot tool for Hyprland";
+    license = lib.licenses.gpl3;
+    inherit (hyprland.meta) platforms;
+    maintainers = with lib.maintainers; [
+      jonas-elhs
+    ];
+  };
+})
