From: "Alexander Ivanov" <saiv46.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create services.lprint
Date: Sun, 15 Feb 2026 16:31:47 +0000
Message-ID: <490740.patch.382358f17ca4@nixpkgs.nixlore.dev>
In-Reply-To: <490740@nixpkgs.nixlore.dev>
References: <490740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490740/commits/382358f17ca418bc8dc78a913265b302e6334ce6
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/lprint.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 nixos/modules/services/misc/lprint.nix

diff --git a/nixos/modules/services/misc/lprint.nix b/nixos/modules/services/misc/lprint.nix
new file mode 100644
index 000000000000..67ebcbe9364b
--- /dev/null
+++ b/nixos/modules/services/misc/lprint.nix
@@ -0,0 +1,34 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  options.services.lprint = {
+    enable = lib.mkOption {
+      default = false;
+      example = true;
+      description = ''
+        Enable support for label printers using LPrint server.
+      '';
+      type = lib.types.bool;
+    };
+  };
+
+  config = lib.mkIf config.services.lprint.enable {
+    systemd.services.lprint = {
+      description = "LPrint Service";
+      after = [ "network.target" "nss-lookup.target" ];
+      requires = [ "avahi-daemon.socket" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.lprint}/bin/lprint server -o log-file=- -o log-level=info";
+        Restart = "on-failure";
+      };
+    };
+    services.avahi.enable = lib.mkDefault true;
+    services.avahi.publish.enable = lib.mkDefault true;
+    services.avahi.publish.userServices = lib.mkDefault true;
+  };
+}
