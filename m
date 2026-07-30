From: "oeilvert" <oeilvert@nixos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librechat: fix undefined cfg.port in openFirewall option
Date: Thu, 30 Jul 2026 19:39:27 +0000
Message-ID: <547508.patch.5fe0cfac8430@nixpkgs.nixlore.dev>
In-Reply-To: <547508@nixpkgs.nixlore.dev>
References: <547508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547508/commits/5fe0cfac84303a20cf486f88f6b42de90e76bd5e
X-GitHub-Login: oeilvert1997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openFirewall option referenced the non-existent cfg.port,
causing evaluation to fail with an 'attribute port missing' error
whenever it was set to true. Use cfg.env.PORT instead, which is
where the actual listen port is stored.

Assisted-by: Claude (Sonnet 5)
---
 nixos/modules/services/web-apps/librechat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
index 932f81404af3..87dbb08823c9 100644
--- a/nixos/modules/services/web-apps/librechat.nix
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -218,7 +218,7 @@ in
       }
     ];
 
-    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall (lib.toInt cfg.env.PORT);
 
     systemd.tmpfiles.settings."10-librechat"."${cfg.dataDir}".d = {
       mode = "0755";
