From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/borgbackup: Remove unnecessary parentheses
Date: Sat, 10 Jan 2026 14:22:13 +0000
Message-ID: <478737.patch.1d58e8b4c8e7@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737/commits/1d58e8b4c8e7aba9a7512805974aaf81e9a8690b
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @dotlambda in https://github.com/NixOS/nixpkgs/pull/447400#discussion_r2401276653
---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 472bdf650555..6c20be2e6e58 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -971,7 +971,7 @@ in
       environment.systemPackages = [
         config.services.borgbackup.package
       ]
-      ++ (lib.flatten (lib.mapAttrsToList mkBorgWrapper jobs));
+      ++ lib.flatten (lib.mapAttrsToList mkBorgWrapper jobs);
     }
   );
 }
