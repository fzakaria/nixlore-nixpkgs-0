From: "Jade Wilk" <j.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pulse-agent: init
Date: Thu, 29 Oct 2026 20:31:54 +0000
Message-ID: <580668.patch.b93f68a3ab3d@nixpkgs.nixlore.dev>
In-Reply-To: <580668@nixpkgs.nixlore.dev>
References: <580668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580668/commits/b93f68a3ab3dfd71f9dfcf84bbad2c21dd9a1dd2
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../services/networking/pulse-agent.nix       | 53 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 nixos/modules/services/networking/pulse-agent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ec6146230c8c..839670e77c54 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -631,6 +631,8 @@ The above example can be migrated via the following structured code block:
 
 - `security.polkit.settings` added for RFC42 style configuration of the polkitd daemon.
 
+- Added `services.pulse-agent` for configuration of the pulse monitoring agent. Refer to the [pulse-agent readme](https://gitlab.com/team-olilo/pulse-agent/#options) for the full list of options.
+
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
 
 - `services.i2pd` has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` needs to be renamed to `serverTunnels` and `clientTunnels` respectively.
diff --git a/nixos/modules/services/networking/pulse-agent.nix b/nixos/modules/services/networking/pulse-agent.nix
new file mode 100644
index 000000000000..98d5587a0c74
--- /dev/null
+++ b/nixos/modules/services/networking/pulse-agent.nix
@@ -0,0 +1,53 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.pulse-agent;
+in
+{
+  options.services.pulse-agent = {
+    enable = lib.mkEnableOption "pulse-agent service";
+
+    package = lib.mkPackageOption pkgs "pulse-agent" { };
+
+    server = lib.mkOption {
+      type = lib.types.str;
+      default = "https://pulse.olilo.co.uk";
+      description = "Pulse server base URL";
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "Extra arguments to pass to pulse-agent.";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Environment file to pass to pulse-agent.";
+    };
+  };
+
+  config = lib.mkIf (cfg.enable == true) {
+    systemd.packages = [ cfg.package ];
+
+    systemd.services.pulse-agent = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = "none";
+        Group = "none";
+        DynamicUser = true;
+        StateDirectory = "pulse-agent";
+        ExecStart = "${lib.getExe cfg.package} --server ${cfg.server} ${lib.concatStringsSep " " cfg.extraArgs}";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        Environment = [
+          "PULSE_QUEUE_FILE=queue.jsonl"
+        ];
+      };
+    };
+  };
+}
