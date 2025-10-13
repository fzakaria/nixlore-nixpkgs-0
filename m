From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tpm2: Fix FAPI directory permission setting
Date: Mon, 13 Oct 2025 01:47:20 +0000
Message-ID: <451523.patch.37874d410631@nixpkgs.nixlore.dev>
In-Reply-To: <451523@nixpkgs.nixlore.dev>
References: <451523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451523/commits/37874d41063188bf776a77c2d5a82b27e1afa81f
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `tssUser` option value for FAPI log directory user in
systemd-tmpfiles rules, instead of hardcoding `tss`.

If `security.tpm2.abrmd.enable = false` (default), `tssUser` is root.

Fixes systemd-tmpfiles-resetup error:
  /etc/tmpfiles.d/00-nixos.conf:<ln>: Failed to resolve user 'tss': No such process
---
 nixos/modules/security/tpm2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 1fefc8f38adc..a8e6efdc780f 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -380,7 +380,7 @@ in
       {
         environment.etc."tpm2-tss/fapi-config.json".source = fapiConfig;
         systemd.tmpfiles.rules = [
-          "d ${cfg.fapi.logDir} 2750 tss ${cfg.tssGroup} -"
+          "d ${cfg.fapi.logDir} 2750 ${cfg.tssUser} ${cfg.tssGroup} -"
           "d ${cfg.fapi.systemDir} 2750 root ${cfg.tssGroup} -"
         ];
       }
