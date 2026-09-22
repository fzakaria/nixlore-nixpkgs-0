From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprtasking: init at 0-unstable-2026-09-20
Date: Tue, 22 Sep 2026 13:33:38 +0000
Message-ID: <565841.patch.aafdc77298f3@nixpkgs.nixlore.dev>
In-Reply-To: <565841@nixpkgs.nixlore.dev>
References: <565841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565841/commits/aafdc77298f36fd84f51c13c0ad1a40528914617
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/hyprtasking.nix   | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index dda8a3b3a80e..a27e27a4d075 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -43,6 +43,7 @@ let
     { hyprgrass = import ./hyprgrass.nix; }
     { hyprspace = import ./hyprspace.nix; }
     { hyprsplit = import ./hyprsplit.nix; }
+    { hyprtasking = import ./hyprtasking.nix; }
     (import ./hyprland-plugins.nix)
     { imgborders = import ./imgborders.nix; }
     (lib.optionalAttrs config.allowAliases {
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix
new file mode 100644
index 000000000000..8d1eb80e7dc3
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  meson,
+  fetchFromGitHub,
+  ninja,
+  mkHyprlandPlugin,
+  nix-update-script,
+}:
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hyprtasking";
+  version = "0-unstable-2026-09-20";
+
+  src = fetchFromGitHub {
+    owner = "raybbian";
+    repo = "hyprtasking";
+    rev = "12d1c68c5b9cc6ca169403cf4fde067fd78bbf62";
+    hash = "sha256-2K6YGGahYJVepvoUkKjHHW1Yr0izKwyoN30CDwoZYNw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    homepage = "https://github.com/raybbian/hyprtasking";
+    description = "Powerful workspace management plugin for Hyprland";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+  };
+})
