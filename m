From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/rtkit: harden systemd service"
Date: Fri, 24 Oct 2025 05:13:50 +0000
Message-ID: <455126.patch.5e3d5a3d1240@nixpkgs.nixlore.dev>
In-Reply-To: <455126@nixpkgs.nixlore.dev>
References: <455126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455126/commits/5e3d5a3d124079ab5cbc5230e18fbb11fbadb8fe
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix | 43 +++-----------------------------
 1 file changed, 4 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index d7c6df17f03b..a5916f1173b7 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -57,45 +57,10 @@ in
     systemd.packages = [ package ];
 
     systemd.services.rtkit-daemon = {
-      serviceConfig = {
-        ExecStart = [
-          "" # Resets command from upstream unit.
-          "${package}/libexec/rtkit-daemon ${utils.escapeSystemdExecArgs cfg.args}"
-        ];
-
-        # Needs to verify the user of the processes.
-        PrivateUsers = "full";
-        # Needs to access other processes to modify their scheduling modes.
-        ProcSubset = "all";
-        ProtectProc = "default";
-        # Canary needs to be realtime.
-        RestrictRealtime = false;
-
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = "disconnected";
-        ProtectClock = true;
-        ProtectControlGroups = "strict";
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [ "AF_UNIX" ];
-        IPAddressDeny = "any";
-        RestrictNamespaces = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "@mount" # Needs chroot(1)
-        ];
-        UMask = "0777";
-      };
+      serviceConfig.ExecStart = [
+        "" # Resets command from upstream unit.
+        "${package}/libexec/rtkit-daemon ${utils.escapeSystemdExecArgs cfg.args}"
+      ];
     };
 
     users.users.rtkit = {
