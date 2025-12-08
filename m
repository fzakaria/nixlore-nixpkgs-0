From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: avoid creating unneeded users/groups
Date: Mon, 08 Dec 2025 16:23:13 +0000
Message-ID: <469030.patch.67bad8c2550e@nixpkgs.nixlore.dev>
In-Reply-To: <469030@nixpkgs.nixlore.dev>
References: <469030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469030/commits/67bad8c2550e820b3a9eea2f134318f1cb6c4512
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24c247ab97bd95acc523b735870b1c3d6c0b99d8)
---
 nixos/modules/services/databases/redis.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index c92ec2508490..157a6c6b84e3 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -479,12 +479,12 @@ in
         isSystemUser = true;
         group = redisName name;
       }
-    ) enabledServers;
+    ) (lib.filterAttrs (name: conf: conf.user == redisName name) enabledServers);
     users.groups = lib.mapAttrs' (
       name: conf:
       lib.nameValuePair (redisName name) {
       }
-    ) enabledServers;
+    ) (lib.filterAttrs (name: conf: conf.group == redisName name) enabledServers);
 
     systemd.services = lib.mapAttrs' (
       name: conf:
