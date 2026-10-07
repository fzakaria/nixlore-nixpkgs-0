From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/upki: change timer trigger
Date: Wed, 07 Oct 2026 18:02:22 +0000
Message-ID: <571447.patch.63548f4a43b3@nixpkgs.nixlore.dev>
In-Reply-To: <571447@nixpkgs.nixlore.dev>
References: <571447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571447/commits/63548f4a43b3a2307e9303ecb02f3c69f7fcbdba
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the OnActiveSec= to OnBootSec= to avoid triggering it on
nixos-rebuild. Also makes changes based on Ubuntu's packaging choices.
---
 nixos/modules/programs/upki.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
index 7c5c0bd777bc..0eebf4fd1e9a 100644
--- a/nixos/modules/programs/upki.nix
+++ b/nixos/modules/programs/upki.nix
@@ -64,7 +64,7 @@ in
         User = "upki";
         Group = "upki";
         ConfigurationDirectory = "upki";
-        CacheDirectory = "upki";
+        CacheDirectory = "upki/revocation";
         CacheDirectoryMode = "0755";
         UMask = "0022";
 
@@ -77,16 +77,24 @@ in
         ProtectHome = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
+        ProtectKernelLogs = true;
         ProtectSystem = "strict";
         RestrictAddressFamilies = [
-          "AF_UNIX"
           "AF_INET"
           "AF_INET6"
         ];
         RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        ProcSubset = "pid";
         SystemCallArchitectures = "native";
         SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = "@system-service";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+        ];
+        CapabilityBoundingSet = [ "" ];
+        AmbientCapabilities = [ "" ];
       };
     };
 
@@ -94,7 +102,7 @@ in
       description = "Update the upki cache every ${cfg.interval}";
       wantedBy = [ "timers.target" ];
       timerConfig = {
-        OnActiveSec = "0";
+        OnBootSec = "10min";
         OnUnitActiveSec = cfg.interval;
       };
     };
