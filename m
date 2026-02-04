From: "Max Koon" <22125083+k2on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprselect: init at 0.53.0
Date: Wed, 04 Feb 2026 02:59:03 +0000
Message-ID: <486807.patch.b0e43b13e7f4@nixpkgs.nixlore.dev>
In-Reply-To: <486807@nixpkgs.nixlore.dev>
References: <486807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486807/commits/b0e43b13e7f4eb8fc0a0d85091bf0593812636e0
X-GitHub-Login: k2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hyprselect.nix    | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprselect.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprselect.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprselect.nix
new file mode 100644
index 000000000000..1ae8f6b50280
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprselect.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  mkHyprlandPlugin,
+  fetchFromGitHub,
+}:
+
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hyprselect";
+  version = "0.53.1";
+
+  src = fetchFromGitHub {
+    owner = "jmanc3";
+    repo = "hyprselect";
+    rev = "f9651b5fd64c730ee164a6fee6a08d0398dcbe0a";
+    hash = "sha256-tY8EdfsjlUOuQ9v/POqpyLlkRO5wqEVSE9UeHfXuaGk=";
+  };
+
+  inherit (hyprland) nativeBuildInputs;
+
+  meta = with lib; {
+    homepage = "https://github.com/jmanc3/hyprselect";
+    description = "A plugin that adds a completely useless desktop selection box to Hyprland";
+    license = licenses.unlicense;
+    platforms = platforms.linux;
+  };
+})
