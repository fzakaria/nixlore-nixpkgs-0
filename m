From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/tpm2: create directories for FAPI
Date: Thu, 04 Sep 2025 21:31:11 +0000
Message-ID: <440251.patch.ddd27d1a4b2a@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/ddd27d1a4b2aa5012a7b2725b76e44f290944657
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/tpm2.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 1c274842beec..ca7dd967a531 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -356,6 +356,10 @@ in
 
       {
         environment.etc."tpm2-tss/fapi-config.json".source = fapiConfig;
+        systemd.tmpfiles.rules = [
+          "d ${cfg.fapi.logDir} 2750 tss ${cfg.tssGroup} -"
+          "d ${cfg.fapi.systemDir} 2750 root ${cfg.tssGroup} -"
+        ];
       }
     ]
   );
