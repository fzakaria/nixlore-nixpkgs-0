From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gitea: increase start up time out
Date: Sat, 13 Dec 2025 00:40:30 +0000
Message-ID: <470310.patch.4ae9d9dc613d@nixpkgs.nixlore.dev>
In-Reply-To: <470310@nixpkgs.nixlore.dev>
References: <470310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470310/commits/4ae9d9dc613d54eb02bc85464b3f7ac7e7c03db0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For migrations on not even a medium sized instances, the default 90s are
not enough.

(cherry picked from commit 602831a1419f608cd58cc25119a25ae40f743b68)
(cherry picked from commit 81f612b14ce89c39fa43c90eb3f59afc46e2a596)
---
 nixos/modules/services/misc/gitea.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 70a762368b38..80f70173bb35 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -913,6 +913,8 @@ in
         ]
         ++ lib.optional (useSendmail && config.services.postfix.enable) "/var/lib/postfix/queue/maildrop";
         UMask = "0027";
+        # one mid size deployments, Gitea already gets killed when doing DB migrations
+        TimeoutStartSec = "3m";
 
         # Sandboxing
         CapabilityBoundingSet = "";
