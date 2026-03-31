From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.hyprland-monitors: init at 0.8.0
Date: Tue, 31 Mar 2026 18:44:26 +0000
Message-ID: <505419.patch.571894340229@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419/commits/571894340229030c21978a5426d34e37010c5604
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 .../hyprland-monitors/default.nix             | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyprland-monitors/default.nix

diff --git a/pkgs/development/python-modules/hyprland-monitors/default.nix b/pkgs/development/python-modules/hyprland-monitors/default.nix
new file mode 100644
index 000000000000..67052ce556eb
--- /dev/null
+++ b/pkgs/development/python-modules/hyprland-monitors/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hyprland-socket,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hyprland-monitors";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BlueManCZ";
+    repo = "hyprland-monitors";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a7fEDPPN9XYsrpE99C9c9MZGpqg24ZlY6vvHzgvNtzc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ hyprland-socket ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "hyprland_monitors" ];
+
+  meta = {
+    description = "Monitor management utilities for Hyprland";
+    homepage = "https://github.com/BlueManCZ/hyprland-monitors";
+    changelog = "https://github.com/BlueManCZ/hyprland-monitors/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 597e191655c9..42ec636047fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7314,6 +7314,8 @@ self: super: with self; {
 
   hyprland-config = callPackage ../development/python-modules/hyprland-config { };
 
+  hyprland-monitors = callPackage ../development/python-modules/hyprland-monitors { };
+
   hyprland-schema = callPackage ../development/python-modules/hyprland-schema { };
 
   hyprland-socket = callPackage ../development/python-modules/hyprland-socket { };
