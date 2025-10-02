From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/openlinkhub: init
Date: Thu, 02 Oct 2025 11:34:16 +0000
Message-ID: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
In-Reply-To: <447973@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973/commits/c03d52ef995004f3d97054de421eaf370cc461ac
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/openlinkhub.nix | 52 ++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/programs/openlinkhub.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2bf95dc1c926..179c80fbd129 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -286,6 +286,7 @@
   ./programs/obs-studio.nix
   ./programs/oddjobd.nix
   ./programs/opengamepadui.nix
+  ./programs/openlinkhub.nix
   ./programs/openvpn3.nix
   ./programs/partition-manager.nix
   ./programs/pay-respects.nix
diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
new file mode 100644
index 000000000000..724f3fa64a42
--- /dev/null
+++ b/nixos/modules/programs/openlinkhub.nix
@@ -0,0 +1,52 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.openlinkhub;
+  pkg = config.programs.openlinkhub.package;
+in
+{
+  options.programs.openlinkhub = {
+    enable = lib.mkEnableOption "openlinkhub";
+    package = lib.mkPackageOption pkgs [ "delta" "openlinkhub" ] { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.openlinkhub = {
+      isSystemUser = true;
+      group = "openlinkhub";
+    };
+    users.groups.openlinkhub = { };
+
+    systemd.services.openlinkhub = {
+      description = "Open source interface for iCUE LINK System Hub, Corsair AIOs and Hubs";
+      after = [ "sleep.target" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        for dir in database static web; do
+          if ! [[ -d $dir ]]; then
+            cp -r ${pkg}/share/OpenLinkHub/$dir .
+            chmod -R u+w $dir
+          fi
+        done
+      '';
+
+      serviceConfig = {
+        ExecStart = lib.getExe pkg;
+        ExecReload = "kill -s HUB $MAINPID";
+        User = "openlinkhub";
+        Group = "openlinkhub";
+        StateDirectory = "OpenLinkHub";
+        WorkingDirectory = "/var/lib/OpenLinkHub";
+      };
+    };
+
+    environment.systemPackages = [ pkg ];
+
+    services.udev.packages = [ pkg ];
+  };
+}
