From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(crowdsec): enroll machine if file exists
Date: Tue, 30 Dec 2025 14:49:43 +0000
Message-ID: <475327.patch.ccbbb3080a51@nixpkgs.nixlore.dev>
In-Reply-To: <475327@nixpkgs.nixlore.dev>
References: <475327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475327/commits/ccbbb3080a51c7da9f0032f359c3a8157e8a81a2
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 324dfd140df5..37eb31169798 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -601,7 +601,7 @@ in
       ]
       ++ lib.optionals (cfg.settings.console.tokenFile != null) [
         ''
-          if [ ! -e "${cfg.settings.console.tokenFile}" ]; then
+          if [ -e "${cfg.settings.console.tokenFile}" ]; then
             ${lib.getExe cscli} console enroll "$(cat ${cfg.settings.console.tokenFile})" --name ${cfg.name}
           fi
         ''
