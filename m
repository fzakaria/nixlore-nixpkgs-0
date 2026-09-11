From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tpm2: set perms recursively for FAPI dirs
Date: Fri, 11 Sep 2026 16:57:25 +0000
Message-ID: <562338.patch.f0ec194de1ac@nixpkgs.nixlore.dev>
In-Reply-To: <562338@nixpkgs.nixlore.dev>
References: <562338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562338/commits/f0ec194de1acb97da481acc8ec5eeaece535ef61
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, adjust log dir mode to 2770. [Upstream] uses 2775.

[Upstream]: https://github.com/tpm2-software/tpm2-tss/blob/d32903d1b7b9da7a12020e303fec982449be69ed/dist/tmpfiles.d/tpm2-tss-fapi.conf.in
---
 nixos/modules/security/tpm2.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 88047e64050c..a47d3379271d 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -400,9 +400,13 @@ in
 
       {
         environment.etc."tpm2-tss/fapi-config.json".source = fapiConfig;
+        # Use Z to adjust ownership recursively, as setgid causes new files to inherit group, but not user.
+        # See also https://github.com/tpm2-software/tpm2-tss/issues/1816
         systemd.tmpfiles.rules = [
-          "d ${cfg.fapi.logDir} 2750 ${cfg.tssUser} ${cfg.tssGroup} -"
-          "d ${cfg.fapi.systemDir} 2770 root ${cfg.tssGroup} -"
+          "d ${cfg.fapi.systemDir} 2770 ${cfg.tssUser} ${cfg.tssGroup} - -"
+          "Z ${cfg.fapi.systemDir} ~2770 ${cfg.tssUser} ${cfg.tssGroup} - -"
+          "d ${cfg.fapi.logDir} 2770 ${cfg.tssUser} ${cfg.tssGroup} - -"
+          "Z ${cfg.fapi.logDir} ~2770 ${cfg.tssUser} ${cfg.tssGroup} - -"
         ];
       }
     ]
