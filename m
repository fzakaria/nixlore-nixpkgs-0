From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-server: harden systemd service
Date: Sun, 15 Nov 2026 20:15:51 +0000
Message-ID: <588729.patch.947f5dbf36aa@nixpkgs.nixlore.dev>
In-Reply-To: <588729@nixpkgs.nixlore.dev>
References: <588729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588729/commits/947f5dbf36aae7ad1c66c5fe8398dde231c57260
X-GitHub-Login: frske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/calibre-server.nix  | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
index d05aa14f0045..897a2416444a 100644
--- a/nixos/modules/services/misc/calibre-server.nix
+++ b/nixos/modules/services/misc/calibre-server.nix
@@ -151,6 +151,40 @@ in
         ExecStart = utils.escapeSystemdExecArgs (
           [ "${cfg.package}/bin/calibre-server" ] ++ execFlags ++ [ "--" ] ++ cfg.libraries
         );
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        PrivateMounts = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        SystemCallArchitectures = "native";
+        ProtectKernelTunables = true;
+        RestrictRealtime = true;
+        PrivateIPC = true;
+        PrivatePIDs = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectSystem = "full";
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX" # Unix sockets
+          "AF_INET" # ipv4
+          "AF_INET6" # ipv6
+          "AF_NETLINK"
+        ];
+        SystemCallFilter = [
+          "@system-service"
+        ];
+
       };
 
     };
