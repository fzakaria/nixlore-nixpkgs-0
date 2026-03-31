From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.hyprland-config: init at 0.9.14
Date: Tue, 31 Mar 2026 18:44:25 +0000
Message-ID: <505419.patch.b77dd94a1c6e@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419/commits/b77dd94a1c6ee1b920d5ea0f0bd8abfdc7d31b25
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 .../hyprland-config/default.nix               | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyprland-config/default.nix

diff --git a/pkgs/development/python-modules/hyprland-config/default.nix b/pkgs/development/python-modules/hyprland-config/default.nix
new file mode 100644
index 000000000000..694cfc4bdfcb
--- /dev/null
+++ b/pkgs/development/python-modules/hyprland-config/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hypothesis,
+  lua5_4,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hyprland-config";
+  version = "0.9.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BlueManCZ";
+    repo = "hyprland-config";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jgh/X7M+hdp0NPuA0YnfdYU/sxY9hfl/OCihnzobvm8=";
+  };
+
+  # The Lua reader shells out to an interpreter it looks up on PATH at runtime.
+  # Hyprland links Lua internally and never installs a `lua` binary, so without
+  # this every read of a Lua-mode config raises LuaReaderError.
+  postPatch = ''
+    substituteInPlace src/hyprland_config/_lua/_read/_runner.py \
+      --replace-fail '_LUA_BINARY_CANDIDATES = ("lua", "lua5.5", "lua5.4", "lua5.3", "lua5.2")' \
+                     '_LUA_BINARY_CANDIDATES = ("${lib.getExe lua5_4}",)'
+  '';
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    hypothesis
+    lua5_4 # the test helpers probe PATH for lua/luac themselves
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "hyprland_config" ];
+
+  meta = {
+    description = "Round-trip parser and editor for Hyprland configuration files";
+    homepage = "https://github.com/BlueManCZ/hyprland-config";
+    changelog = "https://github.com/BlueManCZ/hyprland-config/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3a77958c2cf..597e191655c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7312,6 +7312,8 @@ self: super: with self; {
 
   hyppo = callPackage ../development/python-modules/hyppo { };
 
+  hyprland-config = callPackage ../development/python-modules/hyprland-config { };
+
   hyprland-schema = callPackage ../development/python-modules/hyprland-schema { };
 
   hyprland-socket = callPackage ../development/python-modules/hyprland-socket { };
