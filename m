From: "Adam Perkowski" <me@adamperkowski.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nvrs: init module
Date: Fri, 26 Dec 2025 01:02:33 +0000
Message-ID: <474222.patch.adb94e585d7c@nixpkgs.nixlore.dev>
In-Reply-To: <474222@nixpkgs.nixlore.dev>
References: <474222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474222/commits/adb94e585d7c3c7374b0e78ab0f5be204e93e734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: azey <me@azey.net>
Signed-off-by: adam <me@adamperkowski.dev>
(cherry picked from commit 9352b633750186f73ca32e6aac245b8745836629)
---
 nixos/modules/programs/nvrs.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/nvrs.nix

diff --git a/nixos/modules/programs/nvrs.nix b/nixos/modules/programs/nvrs.nix
new file mode 100644
index 000000000000..c8bc8817adcb
--- /dev/null
+++ b/nixos/modules/programs/nvrs.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.programs.nvrs;
+  settingsFormat = pkgs.formats.toml { };
+in
+{
+  meta.maintainers = with lib.maintainers; [ adamperkowski ];
+
+  options.programs.nvrs = {
+    enable = lib.mkEnableOption "nvrs";
+
+    package = lib.mkPackageOption pkgs "nvrs" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+      };
+
+      default = { };
+      description = ''
+        Configuration written to {file}`$XDG_CONFIG_HOME/nvrs/config.toml`
+
+        See <https://nvrs.adamperkowski.dev/configuration.html> for details.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = {
+      "nvrs/nvrs.toml" = lib.mkIf (cfg.settings != { }) {
+        source = settingsFormat.generate "nvrs-config.toml" cfg.settings;
+      };
+    };
+  };
+}
