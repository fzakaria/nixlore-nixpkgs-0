From: "Jennings Zhang" <dev@sl.jennin.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] monero: systemd service hardening configuration
Date: Sat, 14 Mar 2026 16:13:28 +0000
Message-ID: <499861.patch.7010563632fd@nixpkgs.nixlore.dev>
In-Reply-To: <499861@nixpkgs.nixlore.dev>
References: <499861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499861/commits/7010563632fd7eef006c16d92c8ecc1d1bf83104
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/monero.nix | 36 +++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index 5c0388aee32a..32821ed270c6 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -271,7 +271,7 @@ in
       group = "monero";
       description = "Monero daemon user";
       home = cfg.dataDir;
-      createHome = true;
+      createHome = !(lib.strings.hasPrefix "/var/lib/" cfg.dataDir);
     };
 
     users.groups.monero = { };
@@ -298,6 +298,40 @@ in
           0
           1
         ];
+        StateDirectory = lib.mkIf (lib.strings.hasPrefix "/var/lib/" cfg.dataDir) (
+          lib.strings.removePrefix "/var/lib/" cfg.dataDir
+        );
+        ReadWritePaths = lib.mkIf (!(lib.strings.hasPrefix "/var/lib/" cfg.dataDir)) [ cfg.dataDir ];
+        WorkingDirectory = "${cfg.dataDir}";
+        LockPersonality = lib.mkDefault true;
+        NoNewPrivileges = lib.mkDefault true;
+        PrivateDevices = lib.mkDefault true;
+        PrivateMounts = lib.mkDefault true;
+        PrivateNetwork = lib.mkDefault false;
+        PrivateTmp = lib.mkDefault true;
+        PrivateUsers = lib.mkDefault true;
+        ProcSubset = lib.mkDefault "pid";
+        ProtectClock = lib.mkDefault true;
+        ProtectHome = lib.mkDefault true;
+        ProtectHostname = lib.mkDefault true;
+        ProtectSystem = lib.mkDefault "strict";
+        ProtectControlGroups = lib.mkDefault true;
+        ProtectKernelLogs = lib.mkDefault true;
+        ProtectKernelModules = lib.mkDefault true;
+        ProtectKernelTunables = lib.mkDefault true;
+        ProtectProc = lib.mkDefault "invisible";
+        CapabilityBoundingSet = lib.mkDefault "";
+        RemoveIPC = lib.mkDefault true;
+        RestrictNamespaces = lib.mkDefault true;
+        RestrictRealtime = lib.mkDefault true;
+        RestrictSUIDSGID = lib.mkDefault true;
+        SystemCallFilter = "@system-service";
+        UMask = "0077";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
       };
     };
 
