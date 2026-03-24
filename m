From: "toinux" <26522723+itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-channel: fix broken newline in tmpfiles rule - staging
Date: Tue, 24 Mar 2026 19:16:56 +0000
Message-ID: <503125.patch.4bff6a4eb56f@nixpkgs.nixlore.dev>
In-Reply-To: <503125@nixpkgs.nixlore.dev>
References: <503125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503125/commits/4bff6a4eb56f03834d7974dfb821d5a4f58a4e42
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index b05505687193..62af362078ba 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -96,7 +96,7 @@ in
     };
 
     systemd.tmpfiles.rules = lib.mkIf cfg.channel.enable [
-      ''f /root/.nix-channels - - - - ${config.system.defaultChannel} nixos\n''
+      "f /root/.nix-channels - - - - ${config.system.defaultChannel} nixos"
     ];
 
     system.activationScripts.no-nix-channel = mkIf (!cfg.channel.enable) (
