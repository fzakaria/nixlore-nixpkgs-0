From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gitea: sort things more natural
Date: Sat, 13 Dec 2025 00:40:29 +0000
Message-ID: <470310.patch.258e613b162f@nixpkgs.nixlore.dev>
In-Reply-To: <470310@nixpkgs.nixlore.dev>
References: <470310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470310/commits/258e613b162ff25d7a87a01b531e5152db20dd97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f089a37e2c5cab7fcb9997c985eb815ea31782f6)
(cherry picked from commit e954aba66fc9f038db2e4770a9507ff3f3102e97)
---
 nixos/modules/services/misc/gitea.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 668f68b4b66f..70a762368b38 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -913,11 +913,10 @@ in
         ]
         ++ lib.optional (useSendmail && config.services.postfix.enable) "/var/lib/postfix/queue/maildrop";
         UMask = "0027";
-        # Capabilities
+
+        # Sandboxing
         CapabilityBoundingSet = "";
-        # Security
         NoNewPrivileges = !useSendmail;
-        # Sandboxing
         ProtectSystem = "strict";
         ProtectHome = true;
         PrivateTmp = true;
