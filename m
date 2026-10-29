From: "awa2333" <62987171+awa2333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mihomo: add bindPrivilegedPorts option
Date: Thu, 29 Oct 2026 12:38:22 +0000
Message-ID: <580494.patch.4535196ba6a0@nixpkgs.nixlore.dev>
In-Reply-To: <580494@nixpkgs.nixlore.dev>
References: <580494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580494/commits/4535196ba6a0e3e42c88d571ef42d5e2abf547a8
X-GitHub-Login: awa2333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mihomo.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index 584a6ef0e90b..7469b70991d7 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -16,7 +16,8 @@ let
     ++ lib.optionals cfg.processesInfo [
       "CAP_DAC_READ_SEARCH"
       "CAP_SYS_PTRACE"
-    ];
+    ]
+    ++ lib.optional cfg.bindPrivilegedPorts "CAP_NET_BIND_SERVICE";
   CapabilityBoundingSet = AmbientCapabilities;
 in
 {
@@ -64,6 +65,10 @@ in
     processesInfo = lib.mkEnableOption ''
       necessary capabilities for rules about process information such as `process-name`
     '';
+
+    bindPrivilegedPorts = lib.mkEnableOption ''
+      capability (`CAP_NET_BIND_SERVICE`) for Mihomo to bind to privileged ports (such as port 53)
+    '';
   };
 
   config = lib.mkIf cfg.enable {
@@ -134,9 +139,11 @@ in
         SystemCallFilter = "@system-service bpf";
         UMask = "0077";
       }
+      // lib.optionalAttrs (cfg.tunMode || cfg.bindPrivilegedPorts) {
+        PrivateUsers = false;
+      }
       // lib.optionalAttrs cfg.tunMode {
         PrivateDevices = false;
-        PrivateUsers = false;
         RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
       };
     };
