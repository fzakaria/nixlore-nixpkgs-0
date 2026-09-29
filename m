From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/nordvpn: harden nordvpnd systemd sandboxing
Date: Tue, 29 Sep 2026 14:42:24 +0000
Message-ID: <568291.patch.2e53ac516296@nixpkgs.nixlore.dev>
In-Reply-To: <568291@nixpkgs.nixlore.dev>
References: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291/commits/2e53ac5162964691208f284fc8a09842e6d0ba78
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ProtectSystem = "strict", RestrictNamespaces,
RestrictAddressFamilies, NoNewPrivileges, ProtectControlGroups,
DeviceAllow to nordvpnd's unit, and convert AmbientCapabilities/
CapabilityBoundingSet to list form.

Keep the reverse-path filtering advice in the documentation: these
sandboxing changes do not replace the firewall configuration.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
Assisted-by: OpenCode (GPT-6.1 Sol, openai/gpt-6.1-sol)
---
 nixos/modules/services/networking/nordvpn.md  | 28 ++++++++++++-------
 nixos/modules/services/networking/nordvpn.nix | 26 ++++++++++++++---
 2 files changed, 40 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
index 06016098894a..8e90cdbffb9f 100644
--- a/nixos/modules/services/networking/nordvpn.md
+++ b/nixos/modules/services/networking/nordvpn.md
@@ -20,7 +20,17 @@ A minimal configuration in NixOS appears as follows:
 When using a firewall, set `networking.firewall.checkReversePath` to `"loose"` or `false`.
 NordVPN includes a `kill-switch` feature that blocks all packets not associated with the VPN connection.
 
-Additionally, add your user to the `nordvpn` group.
+If you prefer to use your own user and group, you can do so using
+
+```nix
+{
+  services.nordvpn.user = "SOME-USER";
+  services.nordvpn.group = "SOME-GROUP";
+}
+```
+
+Otherwise, the service creates a `nordvpn` user and group.
+Add your user to the `nordvpn` group:
 
 ```nix
 {
@@ -34,15 +44,6 @@ Additionally, add your user to the `nordvpn` group.
 }
 ```
 
-If you prefer to use your own user and group, you can do so using
-
-```nix
-{
-  services.nordvpn.user = "SOME-USER";
-  services.nordvpn.group = "SOME-GROUP";
-}
-```
-
 NordVPN provides several useful CLI commands, including:
 
 ```bash
@@ -61,5 +62,12 @@ Additionally, if you prefer to use the friendly GUI,
 nordvpn-gui
 ```
 
+The NixOS nordvpn service differs from upstream:
+
+- `nordvpnd` runs as an unprivileged user
+- `norduserd` spawns as a user service
+- `nordvpnd`'s systemd unit applies additional sandboxing,
+further minimizing its blast radius
+
 **Disclaimer:** NixOS currently does not support meshnet.
 Contributions welcome!
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 47c0b65cc8ab..493140829753 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -120,21 +120,40 @@ in
         ++ [ nordvpn ]
       );
       serviceConfig = {
-        # nordvpnd needs CAP_NET_ADMIN to configure network interfaces
-        AmbientCapabilities = "CAP_NET_ADMIN";
-        CapabilityBoundingSet = "CAP_NET_ADMIN";
+        # nordvpnd needs CAP_NET_ADMIN to configure network interfaces.
+        AmbientCapabilities = [
+          "CAP_NET_ADMIN"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_NET_ADMIN"
+        ];
+        DeviceAllow = [
+          "/dev/net/tun rw"
+        ];
         ExecStart = lib.getExe' nordvpn "nordvpnd";
         Group = cfg.group;
         KillMode = "process";
+        NoNewPrivileges = "yes";
         NonBlocking = true;
+        ProtectControlGroups = true;
+        ProtectSystem = "strict";
+        ReadWritePaths = "/tmp/";
         Requires = "nordvpnd.socket";
         Restart = "on-failure";
         RestartSec = 5;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = "yes";
         RuntimeDirectory = "nordvpn";
         RuntimeDirectoryMode = "0750";
         StateDirectory = "nordvpn";
         StateDirectoryMode = "0750";
         User = cfg.user;
+        WorkingDirectory = "/var/lib/nordvpn";
       };
       wantedBy = [ "default.target" ];
       wants = [ "network-online.target" ];
@@ -166,7 +185,6 @@ in
       wantedBy = [ "default.target" ];
       wants = [ "network-online.target" ];
     };
-
   };
 
   meta = {
