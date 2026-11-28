From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seerr: additional systemd hardening
Date: Sat, 28 Nov 2026 23:04:27 +0000
Message-ID: <594773.patch.2ebbc215f334@nixpkgs.nixlore.dev>
In-Reply-To: <594773@nixpkgs.nixlore.dev>
References: <594773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773/commits/2ebbc215f33408dbfb22a3480f705db07a437084
X-GitHub-Login: frske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/seerr.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
index e194216e1fc7..eb2f211ea1bb 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -81,6 +81,8 @@ in
         PrivateDevices = true;
         ProtectHostname = true;
         ProtectClock = true;
+        ProtectProc = "invisible";
+        PrivateIPC = true;
         ProtectKernelTunables = true;
         ProtectKernelModules = true;
         ProtectKernelLogs = true;
@@ -90,6 +92,17 @@ in
         RestrictSUIDSGID = true;
         RemoveIPC = true;
         PrivateMounts = true;
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        RestrictNamespaces = true;
+        RestrictAddressFamilies = [
+          "AF_INET" # ipv4
+          "AF_INET6" # ipv6
+        ];
+        SystemCallFilter = [
+          "@system-service"
+        ];
       };
       unitConfig.RequiresMountsFor = [ cfg.configDir ];
     };
