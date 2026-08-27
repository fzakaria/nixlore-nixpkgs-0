From: =?utf-8?q?Dobri=C8=99an_Rare=C8=99_Florin?= <rares.dobrisan+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/rtl-tcp: init module
Date: Thu, 27 Aug 2026 14:25:57 +0000
Message-ID: <557069.patch.db1861c63b23@nixpkgs.nixlore.dev>
In-Reply-To: <557069@nixpkgs.nixlore.dev>
References: <557069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557069/commits/db1861c63b23752d6f104b3a4686cacbdc864952
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/rtl-tcp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/rtl-tcp.nix b/nixos/modules/services/hardware/rtl-tcp.nix
index 18d2ad5bf978..965b915223b7 100644
--- a/nixos/modules/services/hardware/rtl-tcp.nix
+++ b/nixos/modules/services/hardware/rtl-tcp.nix
@@ -54,7 +54,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/rtl_tcp -a ${cfg.listenAddress} -p ${toString cfg.port} ${lib.escapeShellArgs cfg.extraArgs}";
+        ExecStart = "${cfg.package}/bin/rtl_tcp -a ${cfg.listenAddress} -p ${toString cfg.port} ${utils.escapeSystemdExecArgs cfg.extraArgs}";
         Restart = "on-failure";
         RestartSec = "5s";
         DynamicUser = true;
