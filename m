From: "Jorrit van der Heide" <jorrit+git@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: harden systemd unit
Date: Tue, 27 Oct 2026 06:32:09 +0000
Message-ID: <579557.patch.36d20baa5b1a@nixpkgs.nixlore.dev>
In-Reply-To: <579557@nixpkgs.nixlore.dev>
References: <579557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579557/commits/36d20baa5b1ad1437409fadc422f4fc87bcc8286
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prowlarr's unit had no sandbox beyond what DynamicUser implies, while
Sonarr and Radarr already have one. Prowlarr only talks to indexers and
the other *arr apps over HTTP and writes nothing but its own state, so
it takes Sonarr's hardening as it is, minus the @chown exception that
Sonarr needs for the library files it imports.

systemd-analyze security --offline: 8.2 EXPOSED before, 1.2 OK after.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../services/misc/servarr/prowlarr.nix        | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index d15e52c29244..4e783498d755 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -59,6 +59,38 @@ in
           EnvironmentFile = cfg.environmentFiles;
           ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
           Restart = "on-failure";
+
+          # Hardening
+          CapabilityBoundingSet = "";
+          NoNewPrivileges = true;
+          ProtectHome = true;
+          ProtectClock = true;
+          ProtectKernelLogs = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          ProtectHostname = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          LockPersonality = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@debug"
+            "~@mount"
+          ];
         };
         unitConfig.RequiresMountsFor = [ cfg.dataDir ];
       };
