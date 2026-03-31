From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.hyprland-state: init at 0.4.4
Date: Tue, 31 Mar 2026 18:44:27 +0000
Message-ID: <505419.patch.1348c08ce306@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419/commits/1348c08ce306964f96ba9a4dbafd17742024a561
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 .../python-modules/hyprland-state/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyprland-state/default.nix

diff --git a/pkgs/development/python-modules/hyprland-state/default.nix b/pkgs/development/python-modules/hyprland-state/default.nix
new file mode 100644
index 000000000000..5087734434bf
--- /dev/null
+++ b/pkgs/development/python-modules/hyprland-state/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hyprland-config,
+  hyprland-monitors,
+  hyprland-schema,
+  hyprland-socket,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hyprland-state";
+  version = "0.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BlueManCZ";
+    repo = "hyprland-state";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vb6LIH3DC/6/mbh3Bji/qpil5r0Xp+WiELQ+rL+S6UU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    hyprland-config
+    hyprland-monitors
+    hyprland-schema
+    hyprland-socket
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "hyprland_state" ];
+
+  meta = {
+    description = "Live state interface for Hyprland - options, animations, monitors, binds, and devices";
+    homepage = "https://github.com/BlueManCZ/hyprland-state";
+    changelog = "https://github.com/BlueManCZ/hyprland-state/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42ec636047fb..fe232ea1e1f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7320,6 +7320,8 @@ self: super: with self; {
 
   hyprland-socket = callPackage ../development/python-modules/hyprland-socket { };
 
+  hyprland-state = callPackage ../development/python-modules/hyprland-state { };
+
   hyrule = callPackage ../development/python-modules/hyrule { };
 
   i-pi = callPackage ../development/python-modules/i-pi { };
