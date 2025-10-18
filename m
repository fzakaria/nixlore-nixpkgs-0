From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/sshguard: don't configure iptables chains when using nftables
Date: Sat, 18 Oct 2025 17:39:58 +0000
Message-ID: <453278.patch.043df2261195@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/043df22611958d5d426f27c3d69b4081253edea8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 34 ++++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index a2999abefe1d..0edcc8401b47 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -310,14 +310,21 @@ in
         # of the ipsets. So instead, we create both the ipsets and
         # firewall rules before sshguard starts.
         ExecStartPre =
-          lib.optionals config.networking.firewall.enable [
+          lib.optionals (config.networking.firewall.enable && !config.networking.nftables.enable) [
             "-${pkgs.ipset}/bin/ipset -quiet create -exist sshguard4 hash:net family inet"
             "-${pkgs.iptables}/bin/iptables  -I INPUT -m set --match-set sshguard4 src -j DROP"
           ]
-          ++ lib.optionals (config.networking.firewall.enable && config.networking.enableIPv6) [
-            "-${pkgs.ipset}/bin/ipset -quiet create -exist sshguard6 hash:net family inet6"
-            "-${pkgs.iptables}/bin/ip6tables -I INPUT -m set --match-set sshguard6 src -j DROP"
-          ];
+          ++
+            lib.optionals
+              (
+                config.networking.firewall.enable
+                && !config.networking.nftables.enable
+                && config.networking.enableIPv6
+              )
+              [
+                "-${pkgs.ipset}/bin/ipset -quiet create -exist sshguard6 hash:net family inet6"
+                "-${pkgs.iptables}/bin/ip6tables -I INPUT -m set --match-set sshguard6 src -j DROP"
+              ];
         ExecStart =
           let
             args = lib.concatStringsSep " " (
@@ -334,14 +341,21 @@ in
           in
           "${pkgs.sshguard}/bin/sshguard ${args}";
         ExecStopPost =
-          lib.optionals config.networking.firewall.enable [
+          lib.optionals (config.networking.firewall.enable && !config.networking.nftables.enable) [
             "-${pkgs.iptables}/bin/iptables  -D INPUT -m set --match-set sshguard4 src -j DROP"
             "-${pkgs.ipset}/bin/ipset -quiet destroy sshguard4"
           ]
-          ++ lib.optionals (config.networking.firewall.enable && config.networking.enableIPv6) [
-            "-${pkgs.iptables}/bin/ip6tables -D INPUT -m set --match-set sshguard6 src -j DROP"
-            "-${pkgs.ipset}/bin/ipset -quiet destroy sshguard6"
-          ];
+          ++
+            lib.optionals
+              (
+                config.networking.firewall.enable
+                && !config.networking.nftables.enable
+                && config.networking.enableIPv6
+              )
+              [
+                "-${pkgs.iptables}/bin/ip6tables -D INPUT -m set --match-set sshguard6 src -j DROP"
+                "-${pkgs.ipset}/bin/ipset -quiet destroy sshguard6"
+              ];
         Restart = "always";
         RuntimeDirectory = "sshguard";
         StateDirectory = "sshguard";
