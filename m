From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] nixos/getty: use 'or false' for services.displayManager.enable read
Date: Tue, 07 Apr 2026 18:19:53 +0000
Message-ID: <507676.patch.ed7c9ce8326d@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/ed7c9ce8326dee4d273b3a0909a9b7c44c4bd9cf
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getty.nix reads services.displayManager.enable which is defined in
services/display-managers/default.nix.
---
 nixos/modules/services/ttys/getty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 7f6313936369..283eb9911899 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -171,7 +171,7 @@ in
     # We can't just rely on 'Conflicts=autovt@tty1.service' because
     # 'switch-to-configuration switch' will start 'autovt@tty1.service'
     # and kill the display manager.
-    systemd.targets.getty.wants = lib.mkIf (!config.services.displayManager.enable) [
+    systemd.targets.getty.wants = lib.mkIf (!(config.services.displayManager.enable or false)) [
       "autovt@tty1.service"
     ];
 
