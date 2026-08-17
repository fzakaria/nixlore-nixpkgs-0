From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nebula: Add assertions against device names which are too long
Date: Mon, 17 Aug 2026 20:04:09 +0000
Message-ID: <553699.patch.f1fb012c46d4@nixpkgs.nixlore.dev>
In-Reply-To: <553699@nixpkgs.nixlore.dev>
References: <553699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553699/commits/f1fb012c46d434d149dce43c7f48faf71d2e0108
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 1a11fad86b16..7ef930fff68f 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -36,7 +36,7 @@ let
       };
       tun = {
         disabled = netCfg.tun.disable;
-        dev = if (netCfg.tun.device != null) then netCfg.tun.device else "nebula.${netName}";
+        dev = netCfg.tun.device;
       };
       firewall = {
         inbound = netCfg.firewall.inbound;
@@ -211,7 +211,7 @@ in
 
                 tun.device = lib.mkOption {
                   type = lib.types.nullOr lib.types.str;
-                  default = null;
+                  default = "nebula.${name}";
                   description = "Name of the tun device. Defaults to nebula.\${networkName}.";
                 };
 
@@ -289,6 +289,17 @@ in
 
   # Implementation
   config = lib.mkIf (enabledNetworks != { }) {
+    assertions = lib.mapAttrsToList (netName: netCfg: {
+      # IFNAMSIZ caps network device names to 16 chars (including NULL terminator).
+      # Without this check, users might end up with a truncated interface name.
+      assertion = !netCfg.tun.disable && builtins.stringLength netCfg.tun.device <= 15;
+      message = ''
+        Network device names can't be longer than 15 chars.
+        `config.services.nebula.networks.${netName}.tun.device` is set to "${netCfg.tun.device}" which is above the limit.
+        Please assign `tun.device` to something shorter.
+      '';
+    }) enabledNetworks;
+
     systemd.services = lib.mkMerge (
       lib.mapAttrsToList (
         netName: netCfg:
