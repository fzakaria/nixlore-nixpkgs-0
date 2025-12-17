From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/caddy: Add more lockdown options
Date: Wed, 17 Dec 2025 13:39:15 +0000
Message-ID: <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
In-Reply-To: <471670@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670/commits/120ad0d5459881b01647905bb8584f8e8a0b9ac9
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/caddy/default.nix    | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 2277105069f8..66d06b460d6f 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -449,9 +449,35 @@ in
           EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
 
           # TODO: attempt to upstream these options
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          MemoryDenyWriteExecute = true;
+          LockPersonality = true;
           NoNewPrivileges = true;
+          ProcSubset = "pid";
           PrivateDevices = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
           ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+          ];
         };
     };
 
