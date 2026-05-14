From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] Revert "nixos/console: Fix systemd-vconsole-setup"
Date: Thu, 14 May 2026 15:42:38 +0000
Message-ID: <520129.patch.7fda83d31629@nixpkgs.nixlore.dev>
In-Reply-To: <520129@nixpkgs.nixlore.dev>
References: <520129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520129/commits/7fda83d316291d4fafeef9ef1d83bbec0c571741
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ed6c1b08f9ff07d6e10406650b4924874a2757ec.
---
 nixos/modules/config/console.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 74653918f893..571f723a823f 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -189,9 +189,6 @@ in
             "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) {
               source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps";
             };
-            "/etc/kbd/consolefonts" = lib.mkIf (!cfg.earlySetup && cfg.font != null) {
-              source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/consolefonts";
-            };
           };
           boot.initrd.systemd.additionalUpstreamUnits = [
             "systemd-vconsole-setup.service"
