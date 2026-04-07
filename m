From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/48] nixos/nixos-init: use 'or false' for userborn/sysusers reads
Date: Tue, 07 Apr 2026 21:43:28 +0000
Message-ID: <507740.patch.23d4dcfc6fe7@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/23d4dcfc6fe713c497fcff604cd149f9affadca0
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.userborn.enable is defined in services/system/userborn.nix.
systemd.sysusers.enable is defined in system/boot/systemd/sysusers.nix.
Guard both reads in the nixos-init assertion so the module works
without either loaded.
---
 nixos/modules/system/activation/nixos-init.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 1ab2e546d40a..f396f2b9ff05 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -51,7 +51,7 @@ in
           message = "nixos-init can only be used with system.etc.overlay.enable";
         }
         {
-          assertion = config.services.userborn.enable || config.systemd.sysusers.enable;
+          assertion = (config.services.userborn.enable or false) || (config.systemd.sysusers.enable or false);
           message = "nixos-init can only be used with services.userborn.enable or systemd.sysusers.enable";
         }
         {
