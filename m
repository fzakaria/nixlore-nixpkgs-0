From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] nixos/resolvconf: use 'or false' for services.nscd.enable read
Date: Tue, 07 Apr 2026 18:19:58 +0000
Message-ID: <507676.patch.3bd1cc432c11@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/3bd1cc432c11405733b3df0b5399292366f824c8
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.services.nscd.enable is defined in services/system/nscd.nix.
Guard the read that decides whether to add an nscd-restart trigger.
---
 nixos/modules/config/resolvconf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index 6b8a34f1a029..cbffc83e9e1d 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -21,7 +21,7 @@ let
     # variable with the same name exported by dhcpcd.
     interface_order='lo lo[0-9]*'
   ''
-  + lib.optionalString config.services.nscd.enable ''
+  + lib.optionalString (config.services.nscd.enable or false) ''
     # Invalidate the nscd cache whenever resolv.conf is
     # regenerated.
     libc_restart='/run/current-system/systemd/bin/systemctl try-restart --no-block nscd.service 2> /dev/null'
