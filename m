From: "philboe" <266730+philboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/loki: use grafana-loki.logcli output
Date: Wed, 03 Jun 2026 19:20:41 +0000
Message-ID: <527700.patch.e14f4ce84848@nixpkgs.nixlore.dev>
In-Reply-To: <527700@nixpkgs.nixlore.dev>
References: <527700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527700/commits/e14f4ce84848113288338a30058f739f2f841167
X-GitHub-Login: philboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference logcli output to keep logcli available on PATH.
---
 nixos/modules/services/monitoring/loki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
index e6a4eb535c04..10c5f58cc300 100644
--- a/nixos/modules/services/monitoring/loki.nix
+++ b/nixos/modules/services/monitoring/loki.nix
@@ -101,7 +101,7 @@ in
       }
     ];
 
-    environment.systemPackages = [ cfg.package ]; # logcli
+    environment.systemPackages = [ cfg.package.logcli ];
 
     users.groups.${cfg.group} = { };
     users.users.${cfg.user} = {
