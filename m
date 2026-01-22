From: "Florian Schubert" <30634234+JamesofScout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/traefik: change LimitNPROC to TasksMax
Date: Thu, 22 Jan 2026 02:10:26 +0000
Message-ID: <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
In-Reply-To: <482512@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512/commits/ee9fdd67b9cbd6aaf1ec797acc5ddcdb5ab863b1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NPROC is per UID, which can cause problems in containerized setups; TasksMax
should be preferred as it is only for this service and not the UID.
---
 nixos/modules/services/web-servers/traefik.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index a44c89ba7d70..2f7e6611c342 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -466,7 +466,7 @@ in
         AmbientCapabilities = "cap_net_bind_service";
         CapabilityBoundingSet = "cap_net_bind_service";
         NoNewPrivileges = true;
-        LimitNPROC = 64;
+        TasksMax = 64;
         LimitNOFILE = 1048576;
         PrivateTmp = true;
         PrivateDevices = true;
