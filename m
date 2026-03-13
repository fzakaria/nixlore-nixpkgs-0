From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mullvad-vpn: lower service logging verbosity
Date: Fri, 13 Mar 2026 09:20:56 +0000
Message-ID: <499507.patch.cc154d4ba56c@nixpkgs.nixlore.dev>
In-Reply-To: <499507@nixpkgs.nixlore.dev>
References: <499507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499507/commits/cc154d4ba56ca3dd58fba3de2080b8c7e7e5138f
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-v sets the logging filter to DEBUG, and can spam the service log if vpn
status is queried frequently.
---
 nixos/modules/services/networking/mullvad-vpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index 8ccec7997f82..65ff1dd18433 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -94,7 +94,7 @@ with lib;
       startLimitBurst = 5;
       startLimitIntervalSec = 20;
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/mullvad-daemon -v --disable-stdout-timestamps";
+        ExecStart = "${cfg.package}/bin/mullvad-daemon --disable-stdout-timestamps";
         Restart = "always";
         RestartSec = 1;
       };
