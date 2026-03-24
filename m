From: "toinux" <26522723+itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix: treeFMT
Date: Tue, 24 Mar 2026 14:29:37 +0000
Message-ID: <503065.patch.c92ea11296a5@nixpkgs.nixlore.dev>
In-Reply-To: <503065@nixpkgs.nixlore.dev>
References: <503065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503065/commits/c92ea11296a59abe10917452dc5d58a7435f3d8b
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 71ae5e4e6a64..62af362078ba 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -96,7 +96,7 @@ in
     };
 
     systemd.tmpfiles.rules = lib.mkIf cfg.channel.enable [
-      ''f /root/.nix-channels - - - - ${config.system.defaultChannel} nixos''
+      "f /root/.nix-channels - - - - ${config.system.defaultChannel} nixos"
     ];
 
     system.activationScripts.no-nix-channel = mkIf (!cfg.channel.enable) (
