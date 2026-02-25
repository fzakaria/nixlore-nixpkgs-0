From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: add `relayServerPort` option for peer relay
Date: Wed, 25 Feb 2026 03:59:57 +0000
Message-ID: <493899.patch.0b00b599ac26@nixpkgs.nixlore.dev>
In-Reply-To: <493899@nixpkgs.nixlore.dev>
References: <493899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493899/commits/0b00b599ac26fa19f2350733fd42a74078770e00
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tailscale.nix | 54 ++++++++++++++-----
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 86f7dbe62e99..feeeab14c49b 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -138,6 +138,22 @@ in
       default = [ ];
       example = [ "--no-logs-no-support" ];
     };
+
+    relayServerPort = mkOption {
+      type = types.nullOr (types.either types.port (types.enum [ "" ]));
+      default = null;
+      description = ''
+        The port to use for Tailscale peer relay.
+
+        Set to a port number to enable, `""` to explicitly disable, or `null` (default) to leave the setting unmanaged.
+
+        Note: Tailscale settings are persistent. If you previously set a port and now want to disable it, set this to `""`,
+        or run {command}`tailscale set --relay-server-port=""` manually.
+        Setting it back to `null` will leave the last configured port active in Tailscale's state.
+
+        See <https://tailscale.com/docs/features/peer-relay>
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -234,27 +250,37 @@ in
         '';
     };
 
-    systemd.services.tailscaled-set = mkIf (cfg.extraSetFlags != [ ]) {
-      after = [
-        "tailscaled.service"
-        "tailscaled-autoconnect.service"
-      ];
-      wants = [ "tailscaled.service" ];
-      wantedBy = [ "tailscaled.service" ];
-      serviceConfig = {
-        Type = "oneshot";
+    systemd.services.tailscaled-set =
+      let
+        setFlags =
+          cfg.extraSetFlags
+          ++ lib.cli.toCommandLineGNU { } {
+            relay-server-port = cfg.relayServerPort;
+          };
+      in
+      mkIf (setFlags != [ ]) {
+        after = [
+          "tailscaled.service"
+          "tailscaled-autoconnect.service"
+        ];
+        wants = [ "tailscaled.service" ];
+        wantedBy = [ "tailscaled.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+        };
+        script = ''
+          ${lib.getExe cfg.package} set ${escapeShellArgs setFlags}
+        '';
       };
-      script = ''
-        ${lib.getExe cfg.package} set ${escapeShellArgs cfg.extraSetFlags}
-      '';
-    };
 
     boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
       "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
       "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
     };
 
-    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.port ];
+    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall (
+      [ cfg.port ] ++ lib.optional (builtins.isInt cfg.relayServerPort) cfg.relayServerPort
+    );
 
     networking.firewall.checkReversePath = mkIf (
       cfg.useRoutingFeatures == "client" || cfg.useRoutingFeatures == "both"
