From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixos/apcupsd: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:59 +0000
Message-ID: <450232.patch.c0116a9c28c1@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/c0116a9c28c10f981bd1aab1e1fd41dc5b604a7c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/apcupsd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/apcupsd.nix b/nixos/modules/services/monitoring/apcupsd.nix
index bb031199af77..227bce0b9fd5 100644
--- a/nixos/modules/services/monitoring/apcupsd.nix
+++ b/nixos/modules/services/monitoring/apcupsd.nix
@@ -186,7 +186,6 @@ in
     systemd.services.apcupsd = {
       description = "APC UPS Daemon";
       wantedBy = [ "multi-user.target" ];
-      preStart = "mkdir -p /run/apcupsd/";
       serviceConfig = {
         ExecStart = "${pkgs.apcupsd}/bin/apcupsd -b -f ${configFile} -d1";
         # TODO: When apcupsd has initiated a shutdown, systemd always ends up
@@ -196,6 +195,7 @@ in
         # This reduces the wait time from 90 seconds (default) to just 5. Then
         # systemd kills it with SIGKILL.
         TimeoutStopSec = 5;
+        RuntimeDirectory = "apcupsd";
       };
       unitConfig.Documentation = "man:apcupsd(8)";
     };
