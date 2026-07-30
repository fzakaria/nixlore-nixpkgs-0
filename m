From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprglass: init at 1.1.0
Date: Thu, 30 Jul 2026 19:15:29 +0000
Message-ID: <547498.patch.228c65af4819@nixpkgs.nixlore.dev>
In-Reply-To: <547498@nixpkgs.nixlore.dev>
References: <547498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547498/commits/228c65af48197c2af5687e76c291f01412dee240
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/hyprglass.nix     | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprglass.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index 6f69720f6f3e..0ad373d393ca 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -39,6 +39,7 @@ let
     { hy3 = import ./hy3.nix; }
     { hypr-darkwindow = import ./hypr-darkwindow.nix; }
     { hypr-dynamic-cursors = import ./hypr-dynamic-cursors.nix; }
+    { hyprglass = import ./hyprglass.nix; }
     { hyprgrass = import ./hyprgrass.nix; }
     { hyprspace = import ./hyprspace.nix; }
     { hyprsplit = import ./hyprsplit.nix; }
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprglass.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprglass.nix
new file mode 100644
index 000000000000..603fad3cbbd4
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprglass.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  mkHyprlandPlugin,
+  fetchFromGitHub,
+  nix-update-script,
+  wayland-scanner,
+}:
+
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hyprglass";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprnux";
+    repo = "hyprglass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jq47p3kJ3N/qw8E83lIewjg9hp7oJw9iIYzMT+YPXic=";
+  };
+
+  nativeBuildInputs = [ wayland-scanner ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    mv hyprglass.so "$out/lib/libhyprglass.so"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin to add effects inspired by liquid glass design to transparent windows.";
+    homepage = "https://github.com/hyprnux/hyprglass";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ Username404-59 ];
+    platforms = lib.platforms.linux;
+  };
+})
