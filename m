From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.imgborders: init at 1.0.1
Date: Thu, 02 Apr 2026 13:18:24 +0000
Message-ID: <506018.patch.58e9cd46af3c@nixpkgs.nixlore.dev>
In-Reply-To: <506018@nixpkgs.nixlore.dev>
References: <506018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506018/commits/58e9cd46af3c2587ceb940c90c545510368e7761
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/imgborders.nix    | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index 5d4663fcc3ae..dda8a3b3a80e 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -44,6 +44,7 @@ let
     { hyprspace = import ./hyprspace.nix; }
     { hyprsplit = import ./hyprsplit.nix; }
     (import ./hyprland-plugins.nix)
+    { imgborders = import ./imgborders.nix; }
     (lib.optionalAttrs config.allowAliases {
       hycov = throw "hyprlandPlugins.hycov has been removed because it has been marked as broken since September 2024."; # Added 2025-10-12
       hyprscroller = throw "hyprlandPlugins.hyprscroller has been removed as the upstream project is deprecated. Consider using `hyprlandPlugins.hyprscrolling`."; # Added 2025-05-09
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
new file mode 100644
index 000000000000..f7e387354ced
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromCodeberg,
+  mkHyprlandPlugin,
+  cmake,
+  nix-update-script,
+}:
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "imgborders";
+  version = "1.0.1";
+
+  src = fetchFromCodeberg {
+    owner = "zacoons";
+    repo = "imgborders";
+    tag = finalAttrs.version;
+    hash = "sha256-fCzz4gh8pd7J6KQJB/avYcS0Z7NYpxjznPMtOwypPSQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    mv imgborders.so $out/lib/libimgborders.so
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://codeberg.org/zacoons/imgborders";
+    description = "Add tiling image borders to windows!";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [
+      mrdev023
+    ];
+  };
+})
