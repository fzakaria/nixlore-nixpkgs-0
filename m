From: "JuergenReppSIT" <juergen_repp@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tpm2: fix access rights keystore
Date: Tue, 24 Feb 2026 19:37:08 +0000
Message-ID: <493760.patch.a324f9a52196@nixpkgs.nixlore.dev>
In-Reply-To: <493760@nixpkgs.nixlore.dev>
References: <493760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493760/commits/a324f9a521967a0812051ca310237b0b853d6584
X-GitHub-Login: JuergenReppSIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add write permissions for tss group for tpm2-tss keystore
to enable provisioning for users in tss group.

Signed-off-by: JuergenReppSIT <juergen_repp@web.de>
---
 nixos/modules/security/tpm2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index cf1535e25ac3..b7e5bdd98cd6 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -381,7 +381,7 @@ in
         environment.etc."tpm2-tss/fapi-config.json".source = fapiConfig;
         systemd.tmpfiles.rules = [
           "d ${cfg.fapi.logDir} 2750 ${cfg.tssUser} ${cfg.tssGroup} -"
-          "d ${cfg.fapi.systemDir} 2750 root ${cfg.tssGroup} -"
+          "d ${cfg.fapi.systemDir} 2770 root ${cfg.tssGroup} -"
         ];
       }
     ]
