From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: avoid creating unneeded users/groups
Date: Wed, 19 Nov 2025 05:15:55 +0000
Message-ID: <463088.patch.24c247ab97bd@nixpkgs.nixlore.dev>
In-Reply-To: <463088@nixpkgs.nixlore.dev>
References: <463088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463088/commits/24c247ab97bd95acc523b735870b1c3d6c0b99d8
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
