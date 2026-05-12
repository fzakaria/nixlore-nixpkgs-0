From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/anki-sync-server: Apply hardening settings to service
Date: Tue, 12 May 2026 01:26:16 +0000
Message-ID: <519215.patch.810874af1c63@nixpkgs.nixlore.dev>
In-Reply-To: <519215@nixpkgs.nixlore.dev>
References: <519215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519215/commits/810874af1c633d61d8a0c57c5ef77d53cfba57e5
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../services/misc/anki-sync-server.nix        | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
index a508f434c462..096f7c02b26b 100644
--- a/nixos/modules/services/misc/anki-sync-server.nix
+++ b/nixos/modules/services/misc/anki-sync-server.nix
@@ -128,12 +128,66 @@ in
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
+        RuntimeDirectory = [
+          "anki-sync-server"
+          "anki-sync-server/rootdir"
+          "anki-sync-server/files"
+        ];
+        RuntimeDirectoryMode = "700";
         StateDirectory = name;
+        StateDirectoryMode = "0750";
         ExecStart = anki-sync-server-run;
         Restart = "always";
         LoadCredential = map (
           x: "${specEscape x.user.username}:${specEscape (toString x.user.passwordFile)}"
         ) usersWithIndexesFile;
+        AmbientCapabilities = "";
+        BindPaths = [
+          cfg.baseDirectory
+          "/run/anki-sync-server/files:/run/anki-sync-server"
+        ];
+        BindReadOnlyPaths = [
+          builtins.storeDir
+        ];
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateIPC = true;
+        PrivateMounts = true;
+        PrivatePid = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        ReadWritePaths = [
+          cfg.baseDirectory
+        ];
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RootDirectory = "/run/anki-sync-server/rootdir";
+        SocketBindAllow = [
+          "tcp:${toString cfg.port}"
+        ];
+        SocketBindDeny = "any";
+        SystemCallArchitectures = "native";
+        UMask = 27;
       };
     };
   };
