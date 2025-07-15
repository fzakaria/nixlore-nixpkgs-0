From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/a2boot: init
Date: Tue, 15 Jul 2025 21:18:17 +0000
Message-ID: <425576.patch.1ae83239bd98@nixpkgs.nixlore.dev>
In-Reply-To: <425576@nixpkgs.nixlore.dev>
References: <425576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425576/commits/1ae83239bd9894ead51039e213c729b3621f99c7
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/a2boot.nix   | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 nixos/modules/services/network-filesystems/a2boot.nix

diff --git a/nixos/modules/services/network-filesystems/a2boot.nix b/nixos/modules/services/network-filesystems/a2boot.nix
new file mode 100644
index 000000000000..7c2670700f89
--- /dev/null
+++ b/nixos/modules/services/network-filesystems/a2boot.nix
@@ -0,0 +1,38 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.a2boot;
+in
+{
+  options.services.a2boot = {
+    enable = lib.mkEnableOption "the a2boot daemon";
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.netatalk.partOf = [ "a2boot.service" ];
+    systemd.services.a2boot = {
+      description = "a2boot daemon";
+      unitConfig.Documentation = "man:a2boot(8)";
+      after = [
+        "network.target"
+        "netatalk.service"
+      ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [ pkgs.netatalk ];
+
+      serviceConfig = {
+        Type = "forking";
+        DynamicUser = true;
+        RuntimeDirectory = "a2boot";
+        ExecStart = "${pkgs.netatalk}/bin/a2boot";
+        Restart = "always";
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ matthewcroughan ];
+}
