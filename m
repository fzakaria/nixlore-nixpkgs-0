From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/openvswitch: add external IDs option
Date: Fri, 25 Sep 2026 02:37:40 +0000
Message-ID: <566699.patch.85509f8af847@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/85509f8af847dda73ecd8cfb5421ed1147b4cf9e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol high
---
 nixos/modules/virtualisation/openvswitch.nix | 80 ++++++++++++++++++++
 nixos/tests/openvswitch.nix                  |  7 ++
 2 files changed, 87 insertions(+)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index 45e76b77c13e..bc10dcb271bf 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -12,6 +12,57 @@ with lib;
 let
   cfg = config.virtualisation.vswitch;
 
+  json = builtins.toJSON;
+  externalIdArg = key: value: "external_ids:${json key}=${json value}";
+
+  markerKey = "nixos-managed-external-ids";
+  markerValue = json (lib.attrNames cfg.externalIds);
+
+  externalIds = lib.attrsToList cfg.externalIds;
+
+  configureExternalIds = pkgs.writeShellScript "configure-openvswitch-external-ids" ''
+    set -euo pipefail
+
+    previousKeys="$(
+      ${lib.getExe' cfg.package "ovs-vsctl"} --if-exists get Open_vSwitch . \
+        ${lib.escapeShellArg "external_ids:${json markerKey}"} |
+        ${lib.getExe pkgs.jq} --raw-output '
+          fromjson
+          | if type == "array" and all(.[]; type == "string") then
+              (.[] | tojson)
+            else
+              error("invalid Open vSwitch external_ids ownership marker")
+            end
+        '
+    )"
+
+    args=()
+    while IFS= read -r key; do
+      if [[ -n "$key" ]]; then
+        args+=(-- remove Open_vSwitch . external_ids "$key")
+      fi
+    done <<< "$previousKeys"
+
+    ${lib.concatMapStringsSep "\n" (entry: ''
+      args+=(-- set Open_vSwitch . ${lib.escapeShellArg (externalIdArg entry.name entry.value)})
+    '') externalIds}
+
+    ${
+      if externalIds == [ ] then
+        ''
+          args+=(-- remove Open_vSwitch . external_ids ${lib.escapeShellArg (json markerKey)})
+        ''
+      else
+        ''
+          args+=(-- set Open_vSwitch . ${lib.escapeShellArg (externalIdArg markerKey markerValue)})
+        ''
+    }
+
+    # Commands separated by -- are committed by ovs-vsctl as one transaction,
+    # so settings and their ownership manifest cannot diverge.
+    ${lib.getExe' cfg.package "ovs-vsctl"} "''${args[@]}"
+  '';
+
 in
 {
 
@@ -34,6 +85,15 @@ in
       '';
     };
 
+    externalIds = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = ''
+        Entries to manage in the `Open_vSwitch.external_ids` map. Entries not
+        declared through this option are left unchanged.
+      '';
+    };
+
     package = mkPackageOption pkgs "openvswitch" { };
   };
 
@@ -56,6 +116,13 @@ in
 
     in
     {
+      assertions = [
+        {
+          assertion = !(builtins.hasAttr markerKey cfg.externalIds);
+          message = "Open vSwitch external IDs may not contain ${markerKey}.";
+        }
+      ];
+
       environment.systemPackages = [ cfg.package ];
       boot.kernelModules = [
         "tun"
@@ -143,6 +210,19 @@ in
         };
       };
 
+      systemd.services.ovsdb-external-ids = {
+        description = "Configure Open vSwitch external IDs";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "ovsdb.service" ];
+        requires = [ "ovsdb.service" ];
+        partOf = [ "ovsdb.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = configureExternalIds;
+        };
+      };
+
       systemd.services.ovs-vswitchd = {
         description = "Open_vSwitch Daemon";
         wantedBy = [ "multi-user.target" ];
diff --git a/nixos/tests/openvswitch.nix b/nixos/tests/openvswitch.nix
index 43e62111caee..c9fa2a4282cb 100644
--- a/nixos/tests/openvswitch.nix
+++ b/nixos/tests/openvswitch.nix
@@ -7,6 +7,7 @@
   nodes = {
     node1 = {
       virtualisation.vlans = [ 1 ];
+      virtualisation.vswitch.externalIds."test-key" = "test-value";
 
       networking = {
         useNetworkd = true;
@@ -56,10 +57,16 @@
       node1.start(allow_reboot=True)
       node2.start()
       node1.wait_for_unit("ovsdb.service")
+      node1.wait_for_unit("ovsdb-external-ids.service")
       node1.wait_for_unit("ovs-vswitchd.service")
       node2.wait_for_unit("ovsdb.service")
       node2.wait_for_unit("ovs-vswitchd.service")
 
+      node1.succeed(
+          "ovs-vsctl --bare get Open_vSwitch . "
+          "external_ids:test-key | grep -qx test-value"
+      )
+
       node1.wait_until_succeeds("ping -c1 10.0.0.2", timeout=30)
       node2.wait_until_succeeds("ping -c1 10.0.0.1", timeout=30)
 
