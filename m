From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/sshguard: replace `preStart`/`postStop` with `ExecStartPre`/`ExecStopPost`
Date: Sat, 18 Oct 2025 17:39:48 +0000
Message-ID: <453278.patch.58414fbdbe3a@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/58414fbdbe3aad5c8ea680d62ccc6d948c4af40e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 51 ++++++++++----------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 09c00d08d73d..d0bd467be1e4 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -139,32 +139,6 @@ in
             systemd
           ];
 
-      # The sshguard ipsets must exist before we invoke
-      # iptables. sshguard creates the ipsets after startup if
-      # necessary, but if we let sshguard do it, we can't reliably add
-      # the iptables rules because postStart races with the creation
-      # of the ipsets. So instead, we create both the ipsets and
-      # firewall rules before sshguard starts.
-      preStart =
-        lib.optionalString config.networking.firewall.enable ''
-          ${pkgs.ipset}/bin/ipset -quiet create -exist sshguard4 hash:net family inet
-          ${pkgs.iptables}/bin/iptables  -I INPUT -m set --match-set sshguard4 src -j DROP
-        ''
-        + lib.optionalString (config.networking.firewall.enable && config.networking.enableIPv6) ''
-          ${pkgs.ipset}/bin/ipset -quiet create -exist sshguard6 hash:net family inet6
-          ${pkgs.iptables}/bin/ip6tables -I INPUT -m set --match-set sshguard6 src -j DROP
-        '';
-
-      postStop =
-        lib.optionalString config.networking.firewall.enable ''
-          ${pkgs.iptables}/bin/iptables  -D INPUT -m set --match-set sshguard4 src -j DROP
-          ${pkgs.ipset}/bin/ipset -quiet destroy sshguard4
-        ''
-        + lib.optionalString (config.networking.firewall.enable && config.networking.enableIPv6) ''
-          ${pkgs.iptables}/bin/ip6tables -D INPUT -m set --match-set sshguard6 src -j DROP
-          ${pkgs.ipset}/bin/ipset -quiet destroy sshguard6
-        '';
-
       documentation = [
         "man:sshguard(8)"
         "man:sshguard-setup(8)"
@@ -172,6 +146,22 @@ in
 
       serviceConfig = {
         Type = "simple";
+
+        # The sshguard ipsets must exist before we invoke
+        # iptables. sshguard creates the ipsets after startup if
+        # necessary, but if we let sshguard do it, we can't reliably add
+        # the iptables rules because postStart races with the creation
+        # of the ipsets. So instead, we create both the ipsets and
+        # firewall rules before sshguard starts.
+        ExecStartPre =
+          lib.optionals config.networking.firewall.enable [
+            "${pkgs.ipset}/bin/ipset -quiet create -exist sshguard4 hash:net family inet"
+            "${pkgs.iptables}/bin/iptables  -I INPUT -m set --match-set sshguard4 src -j DROP"
+          ]
+          ++ lib.optionals (config.networking.firewall.enable && config.networking.enableIPv6) [
+            "${pkgs.ipset}/bin/ipset -quiet create -exist sshguard6 hash:net family inet6"
+            "${pkgs.iptables}/bin/ip6tables -I INPUT -m set --match-set sshguard6 src -j DROP"
+          ];
         ExecStart =
           let
             args = lib.concatStringsSep " " (
@@ -187,6 +177,15 @@ in
             );
           in
           "${pkgs.sshguard}/bin/sshguard ${args}";
+        ExecStopPost =
+          lib.optionals config.networking.firewall.enable [
+            "${pkgs.iptables}/bin/iptables  -D INPUT -m set --match-set sshguard4 src -j DROP"
+            "${pkgs.ipset}/bin/ipset -quiet destroy sshguard4"
+          ]
+          ++ lib.optionals (config.networking.firewall.enable && config.networking.enableIPv6) [
+            "${pkgs.iptables}/bin/ip6tables -D INPUT -m set --match-set sshguard6 src -j DROP"
+            "${pkgs.ipset}/bin/ipset -quiet destroy sshguard6"
+          ];
         Restart = "always";
         ProtectSystem = "strict";
         ProtectHome = "tmpfs";
