From: "Bruno Hoffmann" <0xbruno.hoffmann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: Add use of lib.getExe to cat call
Date: Thu, 05 Feb 2026 21:15:35 +0000
Message-ID: <487425.patch.881d48d486d7@nixpkgs.nixlore.dev>
In-Reply-To: <487425@nixpkgs.nixlore.dev>
References: <487425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487425/commits/881d48d486d7a92f00adc3991cb0595cb3dc3208
X-GitHub-Login: Robotix-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 7d89659f5dd1..78d861604dad 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -602,7 +602,7 @@ in
       ++ lib.optionals (cfg.settings.console.tokenFile != null) [
         ''
           if [ ! -e "${cfg.settings.console.tokenFile}" ]; then
-            ${lib.getExe cscli} console enroll "$(cat ${cfg.settings.console.tokenFile})" --name ${cfg.name}
+            ${lib.getExe cscli} console enroll "$(${lib.getExe' pkgs.coreutils "cat"} ${cfg.settings.console.tokenFile})" --name ${cfg.name}
           fi
         ''
       ];
