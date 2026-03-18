From: "chessai-ar" <chessai@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewall-iptables: drop old OUTPUT rules after reload
Date: Wed, 18 Mar 2026 19:44:30 +0000
Message-ID: <501119.patch.9973ea4295d3@nixpkgs.nixlore.dev>
In-Reply-To: <501119@nixpkgs.nixlore.dev>
References: <501119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501119/commits/9973ea4295d3d6b36a8055a7596e32cb581e7ead
X-GitHub-Login: chessai-ar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Zoe Zuser <bacchanalia@users.noreply.github.com>
---
 .../services/networking/firewall-iptables.nix | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index 36b4cfc6f9b7..5328b0c62c4f 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -273,8 +273,32 @@ let
 
     ${cfg.extraStopCommands}
 
+    N_OUTPUT_RULES="$(iptables --list OUTPUT --line-number | tail -1 | cut -d' ' -f1)"
+    ${lib.optionalString config.networking.enableIPv6 ''
+      N_OUTPUT_RULES_IPv6="$(ip6tables --list OUTPUT --line-number | tail -1 | cut -d' ' -f1)"
+    ''}
+
     if ${startScript}; then
       ip46tables -D INPUT -j nixos-drop 2>/dev/null || true
+
+      # Do not clear OUTPUT rules to avoid dropping connections,
+      # instead drop the old rules after reload. Rules are dropped
+      # in reverse order in order to preserve fallthrough behaviour
+      # while rules are being dropped.
+
+      if [[ "$N_OUTPUT_RULES" != "num" ]]; then # Catch case when chain is empty
+        for i in $(seq $N_OUTPUT_RULES -1 1); do
+          iptables -D OUTPUT $i
+        done
+      fi
+
+    ${lib.optionalString config.networking.enableIPv6 ''
+      if [[ "$N_OUTPUT_RULES_IPv6" != "num" ]]; then # Catch case when chain is empty
+        for i in $(seq $N_OUTPUT_RULES_IPv6 -1 1); do
+          ip6tables -D OUTPUT $i
+        done
+      fi
+    ''}
     else
       echo "Failed to reload firewall... Stopping"
       ${stopScript}
@@ -345,7 +369,11 @@ in
       ];
       conflicts = [ "shutdown.target" ];
 
-      path = [ cfg.package ] ++ cfg.extraPackages;
+      path = [
+        pkgs.coreutils
+        cfg.package
+      ]
+      ++ cfg.extraPackages;
 
       # FIXME: this module may also try to load kernel modules, but
       # containers don't have CAP_SYS_MODULE.  So the host system had
