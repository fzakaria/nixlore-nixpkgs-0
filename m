From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.hyprland-socket: init at 0.12.2
Date: Tue, 31 Mar 2026 18:44:24 +0000
Message-ID: <505419.patch.5a4209088526@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419/commits/5a420908852622a7f70ee396a34010fa140a3ab0
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 .../hyprland-socket/default.nix               | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/hyprland-socket/default.nix

diff --git a/pkgs/development/python-modules/hyprland-socket/default.nix b/pkgs/development/python-modules/hyprland-socket/default.nix
new file mode 100644
index 000000000000..c2dd4eaf0d92
--- /dev/null
+++ b/pkgs/development/python-modules/hyprland-socket/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hyprland-socket";
+  version = "0.12.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BlueManCZ";
+    repo = "hyprland-socket";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XPVhHnIwq4Plkuk3uf/IUcg9L0OsZT76cr60x7EG1lc=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "hyprland_socket" ];
+
+  meta = {
+    description = "Typed Python library for Hyprland IPC via Unix sockets";
+    homepage = "https://github.com/BlueManCZ/hyprland-socket";
+    changelog = "https://github.com/BlueManCZ/hyprland-socket/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33ec36f08f18..b3a77958c2cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7314,6 +7314,8 @@ self: super: with self; {
 
   hyprland-schema = callPackage ../development/python-modules/hyprland-schema { };
 
+  hyprland-socket = callPackage ../development/python-modules/hyprland-socket { };
+
   hyrule = callPackage ../development/python-modules/hyrule { };
 
   i-pi = callPackage ../development/python-modules/i-pi { };
