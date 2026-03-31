From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.hyprland-schema: init at 0.7.0
Date: Tue, 31 Mar 2026 18:44:23 +0000
Message-ID: <505419.patch.3ef8700d4438@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419/commits/3ef8700d4438068144a0183f4e4059943b526eec
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 .../hyprland-schema/default.nix               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyprland-schema/default.nix

diff --git a/pkgs/development/python-modules/hyprland-schema/default.nix b/pkgs/development/python-modules/hyprland-schema/default.nix
new file mode 100644
index 000000000000..10d618b86c0a
--- /dev/null
+++ b/pkgs/development/python-modules/hyprland-schema/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  ruff,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hyprland-schema";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BlueManCZ";
+    repo = "hyprland-schema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5wm21kpn7Car4hntm+ZYG0xdRBpfbwI57yCBmoHmooQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    # load-bearing: generate_schema.py formats the module it emits with ruff, and
+    # test_generate.py asserts on the resulting double-quote style. Without ruff on
+    # PATH that formatting is silently skipped and the test fails.
+    ruff
+  ];
+
+  pythonImportsCheck = [ "hyprland_schema" ];
+
+  meta = {
+    description = "Typed Python schema for every Hyprland configuration option";
+    homepage = "https://github.com/BlueManCZ/hyprland-schema";
+    changelog = "https://github.com/BlueManCZ/hyprland-schema/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7dab8f398c4..33ec36f08f18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7312,6 +7312,8 @@ self: super: with self; {
 
   hyppo = callPackage ../development/python-modules/hyppo { };
 
+  hyprland-schema = callPackage ../development/python-modules/hyprland-schema { };
+
   hyrule = callPackage ../development/python-modules/hyrule { };
 
   i-pi = callPackage ../development/python-modules/i-pi { };
