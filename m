From: "Amethyst Nightshade" <111783359+AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec fix if syntax
Date: Fri, 07 Nov 2025 12:01:10 +0000
Message-ID: <459437.patch.08926baa94bf@nixpkgs.nixlore.dev>
In-Reply-To: <459437@nixpkgs.nixlore.dev>
References: <459437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459437/commits/08926baa94bfb648c2f736508033c2ff16d51c93
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix if syntax on line 597 breaking generated update-crowdsec when services.crowdsec.settings.lapi.credentialsFile is set
---
 nixos/modules/services/security/crowdsec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 324dfd140df5..9ce5f0094991 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -594,7 +594,7 @@ in
       ]
       ++ lib.optionals (cfg.settings.capi.credentialsFile != null) [
         ''
-          if ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}" ]; then
+          if [ ! $(${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}") ]; then
             ${lib.getExe cscli} capi register
           fi
         ''
